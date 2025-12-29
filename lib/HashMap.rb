require 'pry-byebug'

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
  attr_accessor :head, :tail, :length

  def initialize(head = nil, tail = nil)
    self.head = head
    self.tail = tail
    self.length = 0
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
      yield current_node, index, counter, start_with_head if block_given?
      counter += 1
      start_with_head = false
    end
  end
end

class HashMap
  attr_accessor :load_factor, :capacity, :num_of_buckets,
                :buckets, :total_keys

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @num_of_buckets = 16
    @buckets = Array.new(16)
    @total_keys = 0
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
    node = Node.new(key, value)
    unless self.buckets[index].nil?
      self.buckets[index].append(node)
    else
      list = LinkedList.new
      self.buckets[index] = list
      self.buckets[index].append(node)
    end
    self.buckets[index].length += 1
  end

  def get(key)
    index = hash(key)
    return self.buckets[index].head.value if self.buckets[index].head.key == key
    return false if self.buckets[index].length <= 1
    self.buckets[index].traverse_list do |current_node|
      if current_node.key == key
        return current_node.value
      end
    end
    return false 
  end

  def has?(key)
    index = hash(key)
    return false if self.buckets[index].head == nil
    return true if self.buckets[index].head.key == key 
    self.buckets[index].traverse_list do |current_node|
      if current_node.key == key
        return true
      end
    end
    return false
  end

  def length
    self.buckets.each do |bucket|
      next if bucket.class == NilClass
      self.total_keys += bucket.length
    end
    self.total_keys
  end

  def remove(key)
    counter = 0
    index = hash(key)
    current_node = self.buckets[index].head
    loop do
      if current_node.key == key
        previous_node = current_node.next_node
          self.buckets[index].head = previous_node if counter < 1
      else
        previous_node = current_node
        current_node = current_node.next_node
        counter += 1
      end
      puts current_node
      break if current_node.next_node.nil?
    end
  end

  def clear
    self.buckets = Array.new(16)
  end

  def keys
    keys = []
    self.buckets.each do |bucket|
      if bucket.class == LinkedList
        keys << bucket.head.key if bucket.length <= 1
        bucket.traverse_list do |current_node, i, c, starts_with_head|
          keys << bucket.head.key if starts_with_head
          keys << current_node.key
        end
      end
    end
    return keys
  end
  def values
    values = []
    self.buckets.each do |bucket|
      if bucket.class == LinkedList
        values << bucket.head.value if bucket.length <= 1
        bucket.traverse_list do |current_node, i, c, starts_with_head|
          values << bucket.head.value if starts_with_head
          values << current_node.value
        end
      end
    end
    return values
  end

  def entries
    head_taken = true
    pairs = []
    self.buckets.each do |bucket|
      if bucket.class == LinkedList
        pair = []
#        if bucket.length <= 1 || head_taken == true
        if head_taken == true
          pair << bucket.head.key
          pair << bucket.head.value 
          pairs << pair
        end
        bucket.traverse_list do |current_node, i, c, starts_with_head|
          pair << current_node.key
          pair << current_node.value
          pairs << pair
        end
        head_taken = false
      end
    end
    pairs
  end
end

hash_map = HashMap.new

hash_map.set('matt', 'red')
hash_map.set('natu', 'blue')
hash_map.set('kratos', 'magenta')
hash_map.set('kristina', 'black')
puts hash_map.has?('matt')


#entries = hash_map.entries
#p entries



hash_map.remove('matt')
puts hash_map.has?('matt')
