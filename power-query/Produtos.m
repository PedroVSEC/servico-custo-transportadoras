let
    Source = Excel.Workbook(File.Contents(PastaDados & "produtos.xlsx"), null, true),
    Produtos_Sheet = Source{[Item="Produtos",Kind="Sheet"]}[Data],
    #"Promoted Headers" = Table.PromoteHeaders(Produtos_Sheet, [PromoteAllScalars=true]),
    #"Changed Type" = Table.TransformColumnTypes(#"Promoted Headers",{{"Listagem de artigos ativos", type text}, {"Column2", type text}, {"Column3", type text}, {"Column4", type any}}),
    #"Removed Top Rows" = Table.Skip(#"Changed Type",1),
    #"Promoted Headers1" = Table.PromoteHeaders(#"Removed Top Rows", [PromoteAllScalars=true]),
    #"Changed Type1" = Table.TransformColumnTypes(#"Promoted Headers1",{{"Categoria", type text}, {"Cod_Produto", type text}, {"Descrição", type text}, {"Peso_kg", type number}}),
    #"Filled Down" = Table.FillDown(#"Changed Type1",{"Categoria"})
in
    #"Filled Down"