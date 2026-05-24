# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#

# MyQuote Seed Data

# MyQuote Seed Data

# Required Accounts
User.find_or_create_by(email: "admin@myquotes.com") do |u|
  u.fname = "John"
  u.lname = "Jones"
  u.password = "admin123"
  u.password_confirmation = "admin123"
  u.is_admin = true
  u.status = "Active"
end

User.find_or_create_by(email: "vinceb@myemail.com") do |u|
  u.fname = "Vincent"
  u.lname = "Brown"
  u.password = "vince123"
  u.password_confirmation = "vince123"
  u.is_admin = false
  u.status = "Active"
end

puts "Required accounts created!"

# Sample Categories
["Metaphysics", "Ethics", "Epistemology", "Logic", "Aesthetics", 
 "Political Philosophy", "Existentialism", "Stoicism"].each do |name|
  Category.find_or_create_by(catname: name)
end

puts "Categories created!"

# Sample Sources
anonymous = Source.find_or_create_by(fname: "Anonymous")
socrates = Source.find_or_create_by(fname: "Socrates", byear: "470 BCE", dyear: "399 BCE")
marcus = Source.find_or_create_by(fname: "Marcus", lname: "Aurelius", byear: "121", dyear: "180")
seneca = Source.find_or_create_by(fname: "Seneca", byear: "4 BCE", dyear: "65")
epictetus = Source.find_or_create_by(fname: "Epictetus", byear: "50", dyear: "135")

puts "Sources created!"

# Sample Quotes
test_user = User.find_by(email: "testuser@email.com") || User.first

Quote.find_or_create_by(qtext: "The unexamined life is not worth living.") do |q|
  q.qyear = "399 BCE"
  q.qcom = "From Plato's Apology"
  q.ispublic = true
  q.user = test_user
  q.source = socrates
  q.category_ids = Category.where(catname: ["Ethics", "Existentialism"]).pluck(:id)
end

Quote.find_or_create_by(qtext: "We suffer more often in imagination than in reality.") do |q|
  q.qyear = "65"
  q.ispublic = true
  q.user = test_user
  q.source = seneca
  q.category_ids = Category.where(catname: ["Stoicism"]).pluck(:id)
end

Quote.find_or_create_by(qtext: "Be yourself; everyone else is already taken.") do |q|
  q.ispublic = true
  q.user = test_user
  q.source = anonymous
  q.category_ids = Category.where(catname: ["Existentialism"]).pluck(:id)
end

Quote.find_or_create_by(qtext: "The only true wisdom is in knowing you know nothing.") do |q|
  q.ispublic = true
  q.user = test_user
  q.source = socrates
  q.category_ids = Category.where(catname: ["Epistemology"]).pluck(:id)
end

puts "Sample quotes created!"

puts "Seeding completed successfully!"