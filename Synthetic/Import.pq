(EventsPath as text) as table =>
let
    Source = Csv.Document(File.Contents(EventsPath), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Names = Table.ColumnNames(Promoted),
    Trimmed = Table.TransformColumns(Promoted,List.Transform(Names, each {_, Text.Trim, type text})),
    Required = if List.AnyTrue(List.Transform(Table.ToRows(Trimmed), each List.ContainsAny(_, {null, ""}))) then error "Missing field" else Trimmed,
    Typed = Table.TransformColumnTypes(Required, {{"month", type text}, {"store", type text}, {"receipt", Int64.Type}, {"sku", Int64.Type}, {"category", type text}, {"units", Int64.Type}, {"list_inr", Int64.Type}, {"discount_pct", Int64.Type}, {"returned", Int64.Type}, {"cost_inr", Int64.Type}, {"net_inr", Int64.Type}, {"profit_inr", Int64.Type}}, "en-US"),
    Checked = if Table.RowCount(Table.Distinct(Typed,{"month", "store", "receipt"})) <> Table.RowCount(Typed) then error "Duplicate event key" else Typed
in
    Checked
