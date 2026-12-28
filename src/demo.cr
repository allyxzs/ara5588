# Command-line demo for ARA 5588 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5588"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5588.summary(lang)
puts Ara5588.privacy_note(lang)
puts
puts "== Ideas =="
Ara5588::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5588.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5588.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5588.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5588::Task.new("venue", true), Ara5588::Task.new("cake")]
guests = [Ara5588::Guest.new("Ana", 1, true), Ara5588::Guest.new("Bob", 1)]
moments = [Ara5588::Moment.new("19:00", "arrival"), Ara5588::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5588.tasks_done(tasks)}/#{tasks.size} (#{Ara5588.progress(Ara5588.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5588.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5588.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5588.budget_share(195.5, guests.size)}"
puts Ara5588.retrospective(moments, lang)
puts Ara5588.welcome("Allyson", lang)
