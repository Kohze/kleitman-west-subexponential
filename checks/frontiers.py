"""Frontier enumeration of shifted Johnson families, with an explicit optional cutoff."""
from itertools import combinations
from math import factorial
from pathlib import Path
import argparse, csv, json
from collections import Counter

if not __debug__:
    raise SystemExit("Enable assertions")


def cutoff(n,r):
    h=factorial(r)
    lo,hi=0,n
    target=n**(h-1)
    while hi-lo>1:
        m=(lo+hi)//2
        if m**h>=target:
            hi=m
        else:
            lo=m
    return hi*n.bit_length()


def indices(m):
    while m:
        b=m&-m
        yield b.bit_length()-1
        m^=b


def solve(n,r,limit=None):
    assert 1<=r<n
    X=list(combinations(range(1,n+1),r))
    N=len(X)
    if limit is None:
        limit=cutoff(n,r)
    universe=(1<<N)-1
    val=[sum(x)-r*(r+1)//2 for x in X]
    bits=[sum(1<<j for j,v in enumerate(val) if v>>b&1)
          for b in range(max(val).bit_length())]
    lower=[0]*N
    nextset=[0]*N
    for i,x in enumerate(X):
        for j,y in enumerate(X):
            if all(a<=b for a,b in zip(y,x)):
                lower[i]|=1<<j
            elif j>i and any(a>b for a,b in zip(x,y)):
                nextset[i]|=1<<j
    best=[-1]*(N+1)
    witness=[0]*(N+1)
    ties=[0]*(N+1)
    minsize=[N+1]*(N+1)
    maxsize=[0]*(N+1)
    count=width=0
    def visit(available,ideal,edges,depth):
        nonlocal count,width
        m=ideal.bit_count()
        count+=1
        if depth>width:
            width=depth
        if edges>best[m]:
            best[m]=edges
            witness[m]=ideal
            ties[m]=1
            minsize[m]=maxsize[m]=depth
        elif edges==best[m]:
            ties[m]+=1
            minsize[m]=min(minsize[m],depth)
            maxsize[m]=max(maxsize[m],depth)
        if depth==limit:
            return
        while available:
            b=available&-available
            available^=b
            i=b.bit_length()-1
            new=lower[i]&~ideal
            gain=sum((new&mask).bit_count()<<t for t,mask in enumerate(bits))
            visit(available&nextset[i],ideal|new,edges+gain,depth+1)
    visit(universe,0,0,0)
    for m,mask in enumerate(witness):
        if best[m]<0:
            continue
        assert mask.bit_count()==m
        lines=Counter(x[:j]+x[j+1:] for i in indices(mask) for x in [X[i]] for j in range(r))
        assert sum(u*(u-1)//2 for u in lines.values())==best[m]
    return dict(n=n,r=r,limit=limit,visited=count,largestEnumerated=width,
                attained=sum(v>=0 for v in best),optimalMax=max(maxsize),
                worstMinimum=max((s for s in minsize if s<=N),default=0),
                maximizingIdeals=sum(ties)),best,witness


def suite():
    root=Path(__file__).resolve().parents[1]/'evidence'
    table={}
    with (root/'frontier-values.csv').open(encoding='ascii') as f:
        for row in list(csv.reader(f))[1:]:
            n,r,m,v=map(int,row)
            a=table.setdefault((n,r),[])
            assert len(a)==m
            a.append(v)
    report=[]
    for (n,r),expected in table.items():
        stats,best,_=solve(n,r)
        assert stats['largestEnumerated']<stats['limit']
        assert best==expected,(n,r)
        report.append(stats)
    out=root/'frontiers.json'
    if out.exists():
        assert json.loads(out.read_bytes())==report
    else:
        out.write_text(json.dumps(report,indent=2)+"\n",encoding="ascii")
    print(len(report),sum(len(a) for a in table.values()),sum(i["visited"] for i in report))
    print(sum(i["maximizingIdeals"] for i in report),max(i["optimalMax"] for i in report))
    print(report[-1])


if __name__=="__main__":
    cli=argparse.ArgumentParser(description=__doc__)
    cli.add_argument('--solve',type=int,nargs=2,metavar=('N','R'))
    cli.add_argument('--limit',type=int)
    args=cli.parse_args()
    if args.solve:
        n,r=args.solve
        a,b,c=solve(n,r,args.limit)
        print(json.dumps(a))
        print("m,score,witness_mask")
        for m,v in enumerate(b):
            if v>=0:
                print(m,v,hex(c[m]),sep=",")
    else:
        suite()
