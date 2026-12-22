function Table(table)
  if #table.colspecs == 3 then
    table.colspecs = {
      { pandoc.AlignLeft, 0.18 },
      { pandoc.AlignLeft, 0.50 },
      { pandoc.AlignLeft, 0.32 }
    }
  end
  return table
end
