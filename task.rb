goods_count = ['Milk-10', 'Milk-20', 'Sugar-10', 'Butter-40']

hash = Hash.new(0)
result = goods_count.each_with_object(hash) do |item, hash|
  name, count = item.split('-')
  hash[name.to_sym] += count.to_i
end

puts result