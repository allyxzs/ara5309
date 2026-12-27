# Command-line demo for ARA 5309 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5309"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5309.summary(lang)
puts Ara5309.privacy_note(lang)
puts
puts "== Ideas =="
Ara5309::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5309.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5309.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5309.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5309::Task.new("venue", true), Ara5309::Task.new("cake")]
guests = [Ara5309::Guest.new("Ana", 1, true), Ara5309::Guest.new("Bob", 1)]
moments = [Ara5309::Moment.new("19:00", "arrival"), Ara5309::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5309.tasks_done(tasks)}/#{tasks.size} (#{Ara5309.progress(Ara5309.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5309.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5309.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5309.budget_share(195.5, guests.size)}"
puts Ara5309.retrospective(moments, lang)
puts Ara5309.welcome("Allyson", lang)
