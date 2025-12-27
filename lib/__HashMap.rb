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

class LinkedList
  attr_accessor :head, :tail, 

  def initialize(head = nil, tail = nil)
    self.head = head
    self.tail = tail
  end

  def append(node)
    self.head = node if self.head.nil?
    self.tail.next_node = node unless self.tail.nil?
    self.tail = node
  end

  def prepend(node)
    place_holder = self.head
    self.head = node
    head.next_node = place_holder
  end

  def traverse_list(index = nil, counter = 0, start_with_head = true)
    current_node = head
    while current_node = current_node.next_node
      data = yield current_node, index, counter, start_with_head if block_given?
      counter += 1
      start_with_head = false
    end
    data
  end
end

class HashMap
  attr_accessor :load_factor, :capacity, :num_of_buckets,
                :buckets, :current_object

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @num_of_buckets = 16
    @buckets = Array.new(16)
    @current_object = nil
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char do |char| 
      hash_code = prime_number * hash_code + char.ord 
#      puts "key: #{key}.each_char { |#{char}| #{hash_code} = #{prime_number} *"
#         + "#{hash_code} + #{char.ord} }"
    end
    hash_code = hash_code % 16
    return hash_code
  end

  def set(key, value)
    index = hash(key)
    puts index
    node = Node.new(key, value)
    if self.buckets[index].nil?
      list = LinkedList.new
      self.buckets[index] = list
    end
    self.buckets[index].append(node)
  end

  def get(key)
    hashed_key = hash(key)
    list = buckets[hashed_key]
    buckets[hashed_key].traverse_list do |current_node|
      puts "key: #{key} : current_node: #{current_node}"
      return list.head.value if key == list.head.key
      return list.current_node.value if current_node.key == key 
    end
  end
  # Use the following whenever accessing a bucket through an index
  #     raise IndexError if index.negative? || index >= @buckets.length
end

list = LinkedList.new
node1 = Node.new('name', 'matt')
node2 = Node.new('color', 'red')
node3 = Node.new('what', 'yes')

list.append(node1)
list.append(node2)
list.append(node3)

list.traverse_list do |current_node, index, counter, starts_with_head| 
  puts list.head.value if starts_with_head == true
  puts current_node.value 
end







