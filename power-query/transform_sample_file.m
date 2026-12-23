let
    Source = Csv.Document(Parameter1,[Delimiter=";", Columns=10, Encoding=1252, QuoteStyle=QuoteStyle.None]),
    #"Change Type" = Table.TransformColumnTypes(Source,{{"Column1", type text}, {"Column2", type text}, {"Column3", type text}, {"Column4", type text}, {"Column5", type text}, {"Column6", type text}, {"Column7", type text}, {"Column8", type text}, {"Column9", type text}, {"Column10", type text}}),
    #"Removed Top Rows" = Table.Skip(#"Change Type",3),
    #"Promoted Headers" = Table.PromoteHeaders(#"Removed Top Rows", [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"N_Encomenda", type text}, {"Data", type text}, {"Cliente", type text}, {"Cod_Produto", type text}, {"Qtd", type text}, {"Valor", type text}, {"Transportadora", type text}, {"Data_Entrega_Prevista", type text}, {"Data_Entrega_Real", type text}, {"Estado", type text}}),
    #"Removed Blank Rows" = Table.SelectRows(#"Changed Type", each not List.IsEmpty(List.RemoveMatchingItems(Record.FieldValues(_), {"", null}))),
    #"So linhas de encomenda" = Table.SelectRows(#"Removed Blank Rows", each Text.StartsWith([N_Encomenda], "ENC-"))
in
    #"So linhas de encomenda"