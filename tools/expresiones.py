#!/usr/bin/env python3
"""El lenguaje de los personajes: las expresiones que van detras de rst 8 (mira si es cierto) y de rst 0x10 (lo guarda en una variable).

Notacion polaca inversa: un byte menor de 0x80 es un numero (0x40 n, el numero n); de 0x80 en adelante, la variable n de la tabla 0x33ED.
Los signos son = > < * & + -. CIERTO ES 0, y por eso & (or) hace de Y, y * (and) hace de O. > quiere decir mayor o igual.
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import frases as F  # noqa: E402

M = F.M
FIN = (0x20, 0xD7, 0xC2, 0xCD, 0xCF, 0xC9, 0xC3, 0x18)
VARS = 0x33ED
NOM = {0x22C1: "dia", 0x22C2: "hora", 0x22E2: "hablando", 0x3397: "abad.estado", 0x3398: "abad.destino", 0x3396: "abad.sitio", 0x2345: "abad.objetos",
       0x337A: "malaquias.destino", 0x3378: "malaquias.sitio", 0x3379: "malaquias.estado", 0x33B9: "berengario.destino", 0x33B7: "berengario.sitio",
       0x33B8: "berengario.estado", 0x234C: "berengario.objetos", 0x33D1: "severino.destino", 0x33CF: "severino.sitio", 0x33D0: "severino.estado",
       0x33E3: "adso.destino", 0x33E1: "adso.sitio", 0x33E2: "adso.estado", 0x2330: "guillermo.objetos", 0x2334: "adso.objetos", 0x2337: "guillermo.objetos2",
       0x2579: "guillermo.x", 0x257A: "guillermo.y", 0x257B: "guillermo.z", 0x2588: "adso.x", 0x258A: "adso.z", 0x25B6: "berengario.x", 0x25B5: "berengario.x",
       0x22FE: "pantalla", 0x35DE: "frase", 0x3367: "fin", 0x336A: "pasa_la_hora", 0x3362: "camara", 0x3376: "puertas", 0x3368: "contador",
       0x3372: "malaquias.muerto", 0x3373: "severino.muerto", 0x3371: "berengario.muerto", 0x22FF: "logros", 0x2300: "logros2", 0x3364: "aviso_al_abad",
       0x336E: "cuenta_malaquias", 0x3366: "faltan", 0x3365: "hora_vista", 0x3375: "visita", 0x336B: "guillermo_en_su_sitio", 0x3374: "severino_aviso",
       0x336D: "azar", 0x3360: "pergamino_guardado", 0x335C: "amanece", 0x335D: "lampara_avisa", 0x335E: "a_oscuras", 0x335B: "lampara_encendida",
       0x3369: "cuenta_dormir", 0x3377: "partida_buena", 0x2340: "malaquias.objetos2", 0x233E: "malaquias.objetos", 0x234E: "berengario.puede_coger",
       0x3881: "algo_a_la_vista", 0x3355: "veneno", 0x253F: "puerta6", 0x2544: "puerta7"}
SIGNO = {"=": "==", "*": "O", "&": "Y", ">": ">=", "<": "<", "+": "+", "-": "-"}
_FR = F.crudas()[0]


def w(a):
    return M[a] | M[a + 1] << 8


def var(c):
    d = w(VARS + 2 * (c & 0x7F))
    return NOM.get(d, "v%04X" % d)


def expresion(p):
    """(texto, direccion de lo que sigue) de la expresion que hay en p."""
    st = []

    def dato(p):
        c = M[p]
        if c == 0x40:
            st.append("%d" % M[p + 1])
            return p + 2
        st.append("%d" % c if c < 0x80 else var(c))
        return p + 1
    p = dato(p)
    while M[p] not in FIN:
        c = chr(M[p])
        if c in SIGNO:
            b, a = st.pop(), st.pop()
            st.append("(%s %s %s)" % (a, SIGNO[c], b))
            p += 1
        else:
            p = dato(p)
    t = " ; ".join(st)
    return (t[1:-1] if t.startswith("(") and _cierra(t) else t), p


def _cierra(t):
    n = 0
    for i, c in enumerate(t):
        n += (c == "(") - (c == ")")
        if n == 0:
            return i == len(t) - 1
    return False


def frase(n):
    return F.frase(_FR[n])


ZONA = [(0x57CD, 0x66DD)]


def comenta(a):
    """El comentario de la instruccion de a, si es del lenguaje; si no, None."""
    op = M[a]
    if op == 0xCF and 0x3000 < a < 0x6700:
        return "cierto si %s" % expresion(a + 1)[0]
    if op == 0xD7 and 0x3000 < a < 0x6700:
        return "%s = %s" % (var(M[a + 1]), expresion(a + 2)[0])
    if op == 0xCD:
        d = w(a + 1)
        if d in (0x4A9F, 0x4AAA):
            t = frase(M[a + 3])
            return "dice la frase 0x%02X%s: %s" % (M[a + 3], " (corta la que hubiera)" if d == 0x4A9F else "", t if len(t) < 90 else t[:86] + "...") if M[a + 3] < 56 and a != 0x35DB else None
        if d == 0x35E0:
            p, r = a + 3, []
            while w(p):
                r.append("%04X" % w(p))
                p += 2
            return "segun el numero, va a: " + " ".join(r)
        if d == 0x50AA:
            return "quita %d de obsequium" % M[a + 3]
    if any(x <= a < y for x, y in ZONA) and op in (0x20, 0xC2):
        return "si no es cierto, salta al caso siguiente"
    if any(x <= a < y for x, y in ZONA) and op == 0x18:
        return "ya esta: salta los demas casos"
    return None
