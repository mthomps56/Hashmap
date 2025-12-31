class Node
  attr_accessor :value, :next_node

  def initialize(value = nil, next_node = nil)
    self.value = value
    self.next_node = next_node 
  end
end

class LinkedList
  attr_accessor :head, :tail

  def initialize (head = nil, tail = nil)
    self.head
    self.tail
  end

  def append(node)
    if self.head == nil
      self.head = node
      self.tail = node
    elsif self.head.next_node == nil
      self.head.next_node = node
    end
    self.tail.next_node = self.tail
    self.tail = node
  end
end

ll = LinkedList.new

node = Node.new(value: 'hi')
ll.append(node)
p ll

node = Node.new(value: 'yoooo')
ll.append(node)
p ll
puts
puts ll.head.value
p ll.tail.value


