# Aissatou Diallo / Capital Advisory
from pathlib import Path
import csv, sqlite3, math, itertools
from decimal import Decimal, ROUND_HALF_UP
root=Path(__file__).resolve().parents[1]
series=root/'07_Data'
db=sqlite3.connect((series/'Etude.sqlite').as_uri()+'?mode=ro',uri=True)
db.row_factory=sqlite3.Row
sql=(root/'04_SQL/Simulation_filtree.sql').read_text(encoding='utf-8').replace('VALUES(2025,NULL,NULL,10,2)','VALUES(?,?,?,?,?)')
facts=list(db.execute('SELECT * FROM Faits'))
groups=sorted({x['Groupe'] for x in facts})
families=sorted({x['Famille'] for x in facts})
assert len(groups)==4 and len(families)==3
rates=[(10, 2), (6, 4), (16, 0)]
def reference(year,group,category,a,b):
    keep=lambda r:r['Mois'].startswith(str(year)) and (not group or r['Groupe']==group) and (not category or r['Famille']==category)
    rows=[x for x in facts if keep(x)]
    total=lambda f:sum(r[f] for r in rows)
    sales=total('CA')
    base=(total('EBITDA')-.03*sales)*.75-.01*sales-.12*(sales-sales/1.045)
    cash=[base*1.045**y/(1+a/100)**y for y in range(1,6)]
    value=sum(cash)+cash[-1]*(1+b/100)/((a-b)/100)
    return [value,value-5500000 if len(rows)==2592 else None]

def run():
    count=0
    for y,g,c,pair in itertools.product(range(2022,2026),[None]+groups,[None]+families,rates):
        args=(y,g,c,*pair)
        expected=reference(*args)
        observed=db.execute(sql,args).fetchone()
        assert len(expected)==len(observed)
        for left,right in zip(expected,observed):
            assert left is right is None or (left is not None and right is not None and math.isclose(left,right,abs_tol=1e-6)),(args,left,right)
        count+=1
    for invalid in [(2019,None,None,*rates[0]),(2025,'Inconnu',None,*rates[0]),(2025,None,'XXX',*rates[0]),(2025,None,None,-10,0)]:
        assert db.execute(sql,invalid).fetchone()[0] is None
    print(count,'scénarios SQL concordants avec le détail, quatre cas invalides sans résultat.')
if __name__=='__main__':run()
