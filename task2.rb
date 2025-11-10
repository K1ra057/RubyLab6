students_scores = "Student1,70 Student3,80 Student2,80"
max_score = 100
upper_bound = 10
lower_bound = 15

students = students_scores.split.map do |pair|
  name = pair.split(',')[0]
  score = pair.split(',')[1]
  [name, score.to_i]
end
top_threshold = max_score * (100 - upper_bound)/100
bottom_threshold = max_score * lower_bound/100

result = students.sort_by { |name, score| [-score, name] }.each_with_object({top: [], middle: [], bottom: []}) do |(name, score), hash|
  if score >= top_threshold
    hash[:top] << name
  elsif score >= bottom_threshold
    hash[:middle] << name
  else
    hash[:bottom] << name
  end
end

puts result
