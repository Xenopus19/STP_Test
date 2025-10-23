class Bag
  include Enumerable

  def initialize
    @items = Hash.new(0)
  end

  def add(item)
    @items[item] += 1
  end


  def each(&block)
    @items.each do |item, count|
      count.times { block.call(item) }
    end
  end


  def size
    @items.values.sum
  end

  def frequencies
    @items.dup
  end

  def median
    return nil if size == 0
    sorted = to_a.sort
    mid = size / 2
    if size.odd?
      sorted[mid]
    else
      (sorted[mid - 1] + sorted[mid]) / 2.0
    end
  end
end