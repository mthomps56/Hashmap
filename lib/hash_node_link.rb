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

# The hash map stores linked lists in its array 
# (or buckets) that consist of a Node(s)
class HashMap
  attr_accessor :load_factor, :capacity, :buckets, :buckets_in_use,
                :max_used_buckets, :number_of_keys

  def initialize(load_factor = 0.75, capacity = 16)
    @load_factor = load_factor
    @capacity = capacity
    @buckets = Array.new(capacity)

    # Max amount of buckets before the amount of buckets doubles
    @max_used_buckets = load_factor * capacity
    @buckets_in_use = 0

    # Stores the number of keys in the map, including 
    # linked lists with more than one node
    @number_of_keys = 0
  end

  def copy_map
    # Copies the HashMap to an array twice the size of the previous Hashmap.

    new_buckets = Array.new(capacity) 
    buckets.each_with_index do |list, location|
      new_buckets[location] = list
    end
    self.buckets = new_buckets
  end

  def increase_map
    # Adds one to the number of buckets in use. Triggers copy_map method
    # once the maxed_used_buckets threshold has been passed. 

    self.buckets_in_use += 1
    if buckets_in_use > max_used_buckets
      self.capacity *= 2
      puts capacity
      copy_map
    end
  end

    

#  def check_map_size
#    used_buckets = 0
#    buckets.each { |b| used_buckets += 1 if b.class == LinkedList }
#    puts
#    puts "#################################################"
#    puts "used buckets #{used_buckets}"
#    puts "max_used_buckets #{max_used_buckets}"
#    puts "capacity before: #{capacity}"
#    self.capacity *= 2 if used_buckets >= max_used_buckets 
#    puts "capacity after: #{capacity}"
#    puts "#################################################"
#    new_size = capacity * load_factor 
#    copy_map if new_size > max_used_buckets
#  end

  def hash(key)
    # Formula to create a hash code out of the keys of
    # a key value pair

    hash_code = 0
    prime_number = 31

    key.each_char do |char| 
      hash_code = prime_number * hash_code + char.ord 
    end
    hash_code = hash_code % 16
    return hash_code
  end

  def set(key, value)
    # Appends a Node to a bucket's LinkedList. Creates a
    # linked list of the bucket is empty.

    node = Node.new(key, value)
    index = hash(key)

    # If the key already exists, overwrite it's value.
    has?(key) ? buckets[index].overwrite(key, value) : 
      self.buckets[index] = LinkedList.new unless self.buckets[index].class == 
                                                                    LinkedList
    self.buckets[index].append(node)
    self.buckets[index].length += 1
    increase_map
  end
  
  def get(key)
    # Finds and retrieves a value's key from the hash map.
    # Returns nil if the key is not found.
    
    index = hash(key)
    return self.buckets[index].head.value if self.buckets[index].head.key == key
    return nil if self.buckets[index].length <= 1
    self.buckets[index].traverse_list do |current_node|
      if current_node.key == key
        return current_node.value
      end
    end
    return nil 
  end

  def remove(key)
    # Removes a Node from a bucket's LinkedList by key. 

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
    # Returns true if a key exists. Return's false otherwise. 
    
    index = hash(key)
    raise IndexError if index.negative? || index >= @buckets.length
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
    # Returns the number of stored keys in the HashMap

    buckets.each do |bucket|
      next if bucket.class == NilClass
      self.number_of_keys += bucket.length
    end
    number_of_keys
  end

  def clear
    # Deletes the entire HashMap

    self.buckets = Array.new(16)
  end

  def keys
    # Returns an array of all keys in the HashMap.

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
    # Returns an array of all values in the HashMap

    values = []
    buckets.each do |bucket|
      next if bucket.class == NilClass
      bucket.traverse_list do |current_node|
        values << current_node.value
      end
    end
    values
  end
  
  def entries
    # Returns an array consisting of arrays of all key/value pairs.

    keys_and_values = []
    buckets.each do |bucket|
      unless bucket.nil?
        bucket.traverse_list do |node|
          keys_and_values << [node.key, node.value]
        end
      end
    end
    keys_and_values
  end

  end

test = HashMap.new

test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('boat', 'water')
test.set('kellogs', 'frosted flakes')
test.set('milk', 'shake')
test.set('one', 'go')
test.set('eight', 'wee')

test.set('apple', 'green')
test.set('apple', 'blue')
#test.set('apple', 'black')
puts test.get('apple')
#puts test.length

index = test.hash('apple')
test.buckets[index].overwrite('apple', 'choo')
puts test.get('apple')
test.buckets[index].traverse_list do |current_node, i, counter|
  puts "key: #{current_node.key}--value: #{current_node.value}"
  puts "counter: #{counter}"
end

