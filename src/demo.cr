# Command-line demo for ARA 4316 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4316"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4316.summary(lang)
puts Ara4316.privacy_note(lang)
puts
puts "== Ideas =="
Ara4316::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4316.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4316.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4316.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4316::Task.new("venue", true), Ara4316::Task.new("cake")]
guests = [Ara4316::Guest.new("Ana", 1, true), Ara4316::Guest.new("Bob", 1)]
moments = [Ara4316::Moment.new("19:00", "arrival"), Ara4316::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4316.tasks_done(tasks)}/#{tasks.size} (#{Ara4316.progress(Ara4316.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4316.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4316.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4316.budget_share(195.5, guests.size)}"
puts Ara4316.retrospective(moments, lang)
puts Ara4316.welcome("Allyson", lang)
