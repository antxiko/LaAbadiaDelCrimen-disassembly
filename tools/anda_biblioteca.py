"""Pregunta al juego por donde se puede andar en la biblioteca: desde cada sitio, un paso en cada direccion, solo con teclas. No mira los planos. Tarda dos minutos.

Uso: anda_biblioteca.py abierto | cerrado   (el espejo)"""
import os,sys,time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import partida as P, escenas as E, planos as L
from maquina import VUELTA
from collections import deque
abierto=sys.argv[1]=='abierto'
g=P.partida(); P.vueltas(g,3); E.lampara(g)
if abierto: g.llama(0x2868)
P.pon(g,P.ADSO,0,0,0); P.pon(g,P.GUILLERMO,0x4B,0x25,0x0B+int(L.Z[1][0x25,0x4B]),0)
for _ in range(4): g.hasta_pc(VUELTA)
G=0x2577
def nodo(): return tuple(g.mem[G+k] for k in (2,3,4))+((g.mem[G+5]&0x80 and (g.mem[G+5]&0xA0,g.mem[G+1]&1)) or 0,)
def corre(n,*t):
    g.pulsa(*t)
    for _ in range(n): g.mem[0x3357]=g.mem[0x3358]=0; g.hasta_pc(VUELTA)
ini=nodo(); padre={ini:None}; q=deque([(ini,g.guarda())]); t0=time.time(); fin=[]; muere=0; ar={}
while q:
    n,f=q.popleft()
    for d in range(4):
        g.vuelve(f)
        try:
            for _ in range(4):
                k=(d-g.mem[G+1])&3
                if not k: break
                corre(1,'derecha' if k==3 else 'izquierda'); corre(1)
            assert g.mem[G+1]==d
            for _ in range(5):
                corre(1,'arriba')
                if nodo()!=n: break
            else: continue
            for _ in range(4):
                if not g.mem[G]&1: break
                corre(1)
        except RuntimeError: muere+=1; continue
        m=nodo()
        if m[2]<0x16 and m[0]<0x3C: continue
        ar.setdefault(n,[]).append(m)
        if m not in padre:
            padre[m]=(n,d); q.append((m,g.guarda()))
print('sitios',len(padre),'muere',muere,'%.0f s'%(time.time()-t0))
def sale(m):
    r=[]
    while m: r.append(m); m=padre[m] and padre[m][0]
    return r[::-1]
bib=[m for m in padre if m[2]>=0x18]
print('en la biblioteca',len(bib),'en el 73:',sum(1 for m in bib if L.pantalla(2,m[0],m[1])==0x73),'ante el espejo (X=22,z=1A):',sorted(hex(m[1]) for m in bib if m[0]==0x22 and m[2]==0x1A))
for nom,cond in (('Finis Africae 18,65',lambda m:m[:2]==(0x18,0x65) and m[2]>=0x18),('ante el espejo',lambda m:m[0]==0x22 and m[2]==0x1A and m[1] in(0x65,0x69,0x6D)),('gafas 67 abajo',lambda m:L.pantalla(2,m[0],m[1])==0x67 and m[2]==0x18)):
    c=[sale(m) for m in bib if cond(m)]
    if not c: print(nom,'NO se llega'); continue
    r=min(c,key=len); p=[]
    for m in r:
        s=L.pantalla(L.nivel(m[2]),m[0],m[1])
        if not p or p[-1]!=s: p.append(s)
    print(nom,len(r)-1,'pasos;',' '.join('%02X'%x for x in p),'; acaba',[hex(v) for v in r[-1][:3]])
import pickle; pickle.dump((padre,ar),open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'work', 'biblioteca_%s.pkl' % sys.argv[1]), 'wb'))
