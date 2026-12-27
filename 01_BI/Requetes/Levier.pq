// Aissatou Diallo / Capital Advisory
let
    Serie = List.Numbers(6,21,0.5),
    Choix = Table.FromList(Serie,Splitter.SplitByNothing(),{"Valeur"}),
    Sortie = Table.TransformColumnTypes(Choix,{{"Valeur",type number}})
in
    Sortie
