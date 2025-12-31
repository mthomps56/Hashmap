require 'pry-byebug'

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

# Each bucket of the hash map is a linked list of nodes.
class LinkedList
  attr_accessor :pre_head, :head, :tail, :length

  def initialize(head = nil, tail = nil)
    self.pre_head = Node.new(nil, self.head)
    self.head = head
    self.tail = tail
    self.length = 0
  end

  def append(node)
    self.pre_head.next_node = self.head
    if self.head == nil
      self.head = node
    elsif self.head.next_node == nil
      self.head.next_node = node
    end
    self.tail = node
    #self.tail.next_node = self.tail
  end

#  def append(node)
#    if self.head.nil?
#      self.head = node 
#      puts "if self.head.nil?" #if self.head.nil?
#    end
#    if self.head.next_node.nil?
#      self.head.next_node = node 
#      puts "if self.head.next_node.nil?" #if self.head.next_node.nil?
#    end
#    unless self.tail.nil?
#      self.tail.next_node = node #unless self.tail.nil?
#      self.tail = node
#      puts "unless self.tail.nil?"
#    end
#  end

  def prepend(node)
    place_holder = self.head
    self.head = node
    head.next_node = place_holder
  end
  
  def traverse_list(index = nil, counter = 0, start_with_head = true)
    current_node = pre_head
    current_node.next_node = head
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
    node = Node.new(key, value)
    index = hash(key)
    self.buckets[index] = LinkedList.new unless self.buckets[index].class == 
                                                                  LinkedList
    self.buckets[index].append(node)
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

  def remove(key)
    index = hash(key)
    if buckets[index].head.key == key
      buckets[index].head == nil
      if buckets[index].head.next_node.class == Node
        buckets[index].head = buckets[index].head.next_node 
        unless buckets[index].head.next_node.class == Node
          buckets[index].tail = buckets[index].head
        end
      end
    else
      current_node = buckets[index].head.next_node
      if current_node.key == key
        buckets[index].head.next_node = current_node.next_node
      else
        current_node = current_node.next_node
      end
    end
  end

  def has?(key)
    index = hash(key)
    return false if buckets[index].class == NilClass
    return true if buckets[index].head.key == key 
    buckets[index].traverse_list do |current_node|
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

  def clear
    self.buckets = Array.new(16)
  end

  def keys
    keys = []
    buckets.each do |bucket|
      next if bucket.class == NilClass
      bucket.traverse_list do |current_node|
        keys << current_node.key
      end
    end
    keys
  end

  def values
    values = []
    buckets.each do |bucket|
      next if bucket.class == NilClass
      bucket.traverse_list do |current_node|
        values << current_node.value
      end
    end
    values
  end

#  def entries
#    head_taken = true
#    pairs = []
#    self.buckets.each do |bucket|
#      if bucket.class == LinkedList
#        pair = []
#        if bucket.length <= 1
#          pair << bucket.head.key
#          pair << bucket.head.value 
#          pairs << pair
#        end
#        bucket.traverse_list do |current_node, i, c, starts_with_head|
#          if starts_with_head == true
#            pair << bucket.head.key
#            pair << bucket.head.value
#            pairs << pair
#          end
#          pair << current_node.key
#          pair << current_node.value
#          pairs << pair
#        end
#      end
#    end
#    pairs
#  end
end


hash_map = HashMap.new

hash_map.set('matt', 'red')
hash_map.set('natu', 'blue')
hash_map.set('kratos', 'magenta')
hash_map.set('kristina', 'black')

puts hash_map.has?('natu')

hash_map.remove_('natu')
puts hash_map.has?('natu')

#puts
#puts "######################################"
#puts hash_map.buckets[index].class
#puts "######################################"

#entries = hash_map.entries
#p entries
#ll = LinkedList.new
#node = Node.new('key', 'value')
#ll.append(node)
#node = Node.new('butt', 'stuff')
#ll.append(node)
#p ll


#hash_map.remove('kratos')
#puts hash_map.has?('kratos')
#puts "END"
