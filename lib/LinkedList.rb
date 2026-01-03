require_relative 'Node'

# Each bucket of the hash map is a linked list of nodes.
class LinkedList
  attr_accessor :pre_head, :head, :tail, :length

  def initialize(head = nil, tail = nil)
    self.pre_head = Node.new(nil, self.head)
    self.head = head
    self.tail = tail
    self.length = 0
  end

  def overwrite(key, value)
    # Changes the value of a specified key.

    traverse_list do |node|
      if node.key == key
        node.value = value
      end
    end
  end

  def append(node)
    # Places Node at the tail of a bucket's LinkedList. Default way to add Node.
    self.pre_head.next_node = self.head
    if head == nil
      self.head = node
    elsif head.next_node == nil
      self.head.next_node = node
    end
    if tail.nil?
      self.tail = node
    else
      self.tail.next_node = node
    end
    self.tail = node
  end

  def prepend(node)
    # Places new Node at the head of the LinkedList. Currently not used.

    place_holder = self.head
    self.head = node
    head.next_node = place_holder
  end
  
  def traverse_list(index = nil, counter = 0, start_with_head = true)
    # Runs head to tail over a bucket's LinkedList

    current_node = pre_head
    current_node.next_node = head
    while current_node = current_node.next_node
      yield current_node, index, counter, start_with_head if block_given?
      counter += 1
      start_with_head = false
    end
  end
end
