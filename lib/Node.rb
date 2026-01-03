# Each bucket's linked list holds a key: value pair and a next_node pointer.
class Node
  attr_accessor :key, :value, :next_node, :data
 
  def initialize(key = nil, value = nil, next_node = nil)
    @data = {}
    @key = key
    @value = value
    @next_node = next_node
    @data[@key] = @value
  end
end

