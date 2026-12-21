require 'minitest/autorun'
require_relative '../../parcel/inventory'

class ParcelInventoryTest < Minitest::Test
  def test_fifo_orders_by_timestamp_and_preserves_input_order_on_ties
    lots = [[20, 'later'], [10, 'Z'], [10, 'A'], [5, 'oldest']]
    original = lots.map(&:dup)

    assert_equal [[5, 'oldest'], [10, 'Z'], [10, 'A'], [20, 'later']], Inventory.fifo(lots)
    assert_equal original, lots
    assert_equal [], Inventory.fifo([])
  end

  def test_shortage_treats_missing_stock_as_zero_and_omits_fulfilled_items
    order = { 'missing' => 3, 'partial' => 5, 'full' => 2, 'extra' => 1, 'zero' => 0 }
    stock = { 'partial' => 2, 'full' => 2, 'extra' => 4 }
    original_order = order.dup
    original_stock = stock.dup

    assert_equal({ 'missing' => 3, 'partial' => 3 }, Inventory.shortage(order, stock))
    assert_equal original_order, order
    assert_equal original_stock, stock
    assert_equal({}, Inventory.shortage({}, {}))
  end

  def test_cartons_rounds_up_only_when_units_remain
    assert_equal 1, Inventory.cartons(10, 10)
    assert_equal 2, Inventory.cartons(20, 10)
    assert_equal 0, Inventory.cartons(0, 10)
    assert_equal 1, Inventory.cartons(1, 10)
    assert_equal 2, Inventory.cartons(11, 10)
  end

  def test_reorder_excludes_stock_at_the_point_and_preserves_insertion_order
    stock = { 'Z' => 2, 'A' => 1, 'equal' => 3, 'above' => 4 }
    original = stock.dup

    assert_equal ['Z', 'A'], Inventory.reorder(stock, 3)
    assert_equal original, stock
    assert_equal [], Inventory.reorder({ 'empty' => 0 }, 0)
    assert_equal [], Inventory.reorder({}, 3)
  end

  def test_totals_accumulates_duplicate_skus_without_changing_lines
    lines = [['A', 2], ['B', 4], ['A', 3], ['A', 2], ['B', 0]]
    original = lines.map(&:dup)

    assert_equal({ 'A' => 7, 'B' => 4 }, Inventory.totals(lines))
    assert_equal original, lines
    assert_equal({}, Inventory.totals([]))
  end
end
