module Inventory
  module_function

  # Sellable units after reservations and quarantined stock; never negative.
  def sellable(stock, reserved, quarantined)
    [stock - reserved - quarantined, 0].max
  end

  # Total units per SKU. Lines are [sku, units] pairs.
  def totals(lines)
    lines.each_with_object({}) do |(sku, units), result|
      result[sku] = result.fetch(sku, 0) + units
    end
  end

  # SKUs with stock strictly below reorder point, in stock hash insertion order.
  def reorder(stock, point)
    stock.select { |_, quantity| quantity < point }.keys
  end

  # Minimum number of cartons needed. Each carton holds capacity > 0 units.
  def cartons(units, capacity)
    (units + capacity - 1) / capacity
  end

  # Oldest lots first by timestamp, preserving input order on ties. Lots are [timestamp, id].
  def fifo(lots)
    lots.each_with_index.sort_by { |(timestamp, _), index| [timestamp, index] }.map(&:first)
  end

  # Return unfilled quantities by SKU, omitting fulfilled items. Missing stock means none.
  def shortage(order, stock)
    order.each_with_object({}) do |(sku, wanted), result|
      missing = wanted - stock.fetch(sku, 0)
      result[sku] = missing if missing.positive?
    end
  end
end
