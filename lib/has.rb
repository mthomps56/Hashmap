def has?(key)
    self.buckets.each do |bucket| 
      next unless bucket.class == LinkedList
      bucket.traverse_list do |current_node, index, counter, 
                                      starts_with_head = true|
        return true if bucket.head.key == key && starts_with_head == true
        return true if current_node.key == key
      end
    end
    return false
  end
end
