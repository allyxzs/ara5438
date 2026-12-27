# Command-line demo for ARA 5438 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5438"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5438.summary(lang)
puts Ara5438.privacy_note(lang)
puts
puts "== Ideas =="
Ara5438::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5438.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5438.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5438.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5438::Task.new("venue", true), Ara5438::Task.new("cake")]
guests = [Ara5438::Guest.new("Ana", 1, true), Ara5438::Guest.new("Bob", 1)]
moments = [Ara5438::Moment.new("19:00", "arrival"), Ara5438::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5438.tasks_done(tasks)}/#{tasks.size} (#{Ara5438.progress(Ara5438.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5438.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5438.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5438.budget_share(195.5, guests.size)}"
puts Ara5438.retrospective(moments, lang)
puts Ara5438.welcome("Allyson", lang)
