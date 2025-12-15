# Seed data for Quiz Manager

puts "Creating users..."

# Create admin user
admin = User.find_or_create_by!(email: 'admin@quizmanager.com') do |user|
  user.name = 'Admin User'
  user.password = 'admin123'
  user.password_confirmation = 'admin123'
  user.role = 'admin'
end
puts "Admin created: #{admin.email} / password: admin123"

# Create test user
test_user = User.find_or_create_by!(email: 'user@quizmanager.com') do |user|
  user.name = 'Test User'
  user.password = 'user123'
  user.password_confirmation = 'user123'
  user.role = 'user'
end
puts "Test user created: #{test_user.email} / password: user123"

puts "\nCreating sample quizzes..."

# Quiz 1: General Knowledge
quiz1 = Quiz.find_or_create_by!(title: "General Knowledge Quiz") do |quiz|
  quiz.description = "Test your knowledge on various topics including science, history, and geography."
  quiz.published = true
end

if quiz1.questions.empty?
  # MCQ Question
  q1 = quiz1.questions.create!(
    content: "What is the capital of France?",
    question_type: "mcq",
    correct_answer: "Paris",
    position: 1
  )
  q1.options.create!(content: "London", position: 1)
  q1.options.create!(content: "Berlin", position: 2)
  q1.options.create!(content: "Paris", position: 3)
  q1.options.create!(content: "Madrid", position: 4)

  # True/False Question
  quiz1.questions.create!(
    content: "The Earth is flat.",
    question_type: "true_false",
    correct_answer: "false",
    position: 2
  )

  # Text Question
  quiz1.questions.create!(
    content: "What is the chemical symbol for water?",
    question_type: "text",
    correct_answer: "H2O",
    position: 3
  )

  # MCQ Question
  q4 = quiz1.questions.create!(
    content: "Which planet is known as the Red Planet?",
    question_type: "mcq",
    correct_answer: "Mars",
    position: 4
  )
  q4.options.create!(content: "Venus", position: 1)
  q4.options.create!(content: "Mars", position: 2)
  q4.options.create!(content: "Jupiter", position: 3)
  q4.options.create!(content: "Saturn", position: 4)
end

# Quiz 2: Programming Basics
quiz2 = Quiz.find_or_create_by!(title: "Programming Basics") do |quiz|
  quiz.description = "A quiz to test your fundamental programming knowledge."
  quiz.published = true
end

if quiz2.questions.empty?
  q5 = quiz2.questions.create!(
    content: "What does HTML stand for?",
    question_type: "mcq",
    correct_answer: "HyperText Markup Language",
    position: 1
  )
  q5.options.create!(content: "High Tech Modern Language", position: 1)
  q5.options.create!(content: "HyperText Markup Language", position: 2)
  q5.options.create!(content: "Home Tool Markup Language", position: 3)
  q5.options.create!(content: "Hyperlinks Text Mark Language", position: 4)

  quiz2.questions.create!(
    content: "JavaScript is the same as Java.",
    question_type: "true_false",
    correct_answer: "false",
    position: 2
  )

  quiz2.questions.create!(
    content: "What keyword is used to define a function in Python?",
    question_type: "text",
    correct_answer: "def",
    position: 3
  )

  q8 = quiz2.questions.create!(
    content: "Which of the following is a version control system?",
    question_type: "mcq",
    correct_answer: "Git",
    position: 4
  )
  q8.options.create!(content: "Python", position: 1)
  q8.options.create!(content: "Git", position: 2)
  q8.options.create!(content: "Docker", position: 3)
  q8.options.create!(content: "Node.js", position: 4)
end

# Quiz 3: Draft quiz (not published)
quiz3 = Quiz.find_or_create_by!(title: "Advanced Mathematics") do |quiz|
  quiz.description = "This quiz is still being developed."
  quiz.published = false
end

if quiz3.questions.empty?
  quiz3.questions.create!(
    content: "What is the derivative of x²?",
    question_type: "text",
    correct_answer: "2x",
    position: 1
  )
end

puts "\n✅ Seed data created successfully!"
puts "=" * 50
puts "👤 Admin Login: admin@quizmanager.com / admin123"
puts "👤 User Login:  user@quizmanager.com / user123"
puts "=" * 50
puts "\nCreated #{Quiz.count} quizzes with #{Question.count} questions!"
