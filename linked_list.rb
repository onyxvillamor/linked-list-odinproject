# linked_list.rb
require_relative 'node'

class LinkedList
  def initialize
    @head = nil
  end

  # Add a new node at the end
  def append(value)
    new_node = Node.new(value)
    if @head.nil?
      @head = new_node
      return
    end

    current = @head
    current = current.next_node while current.next_node
    current.next_node = new_node
  end

  # Add a new node at the beginning
  def prepend(value)
    new_node = Node.new(value)
    new_node.next_node = @head
    @head = new_node
  end

  # Return number of nodes
  def size
    count = 0
    current = @head
    while current
      count += 1
      current = current.next_node
    end
    count
  end

  # Return the first node's value
  def head
    @head&.value
  end

  # Return the last node's value
  def tail
    return nil unless @head
    current = @head
    current = current.next_node while current.next_node
    current.value
  end

  # Return value at index
  def at(index)
    return nil if index < 0
    current = @head
    i = 0
    while current
      return current.value if i == index
      current = current.next_node
      i += 1
    end
    nil
  end

  # Remove the first node
  def pop
    return nil unless @head
    value = @head.value
    @head = @head.next_node
    value
  end

  # Check if a value exists
  def contains?(value)
    current = @head
    while current
      return true if current.value == value
      current = current.next_node
    end
    false
  end

  # Return index of value
  def index(value)
    current = @head
    i = 0
    while current
      return i if current.value == value
      current = current.next_node
      i += 1
    end
    nil
  end

  # Print the list
  def to_s
    return '' unless @head
    str = ''
    current = @head
    while current
      str += "( #{current.value} ) -> "
      current = current.next_node
    end
    str + 'nil'
  end

  # Extra credit: Insert at index
  def insert_at(index, *values)
    raise IndexError, 'Index out of bounds' if index < 0 || index > size

    values.reverse.each do |value|
      if index == 0
        prepend(value)
      else
        prev_node = get_node(index - 1)
        new_node = Node.new(value)
        new_node.next_node = prev_node.next_node
        prev_node.next_node = new_node
      end
    end
  end

  # Extra credit: Remove at index
  def remove_at(index)
    raise IndexError, 'Index out of bounds' if index < 0 || index >= size
    if index == 0
      @head = @head.next_node
      return
    end

    prev_node = get_node(index - 1)
    prev_node.next_node = prev_node.next_node.next_node
  end

  private

  # Helper method to get node object at index
  def get_node(index)
    current = @head
    i = 0
    while current
      return current if i == index
      current = current.next_node
      i += 1
    end
    nil
  end
end
