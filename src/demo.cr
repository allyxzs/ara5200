# Command-line demo for ARA 5200 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5200"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5200.summary(lang)
puts Ara5200.privacy_note(lang)
puts
puts "== Ideas =="
Ara5200::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5200.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5200.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5200.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5200::Task.new("venue", true), Ara5200::Task.new("cake")]
guests = [Ara5200::Guest.new("Ana", 1, true), Ara5200::Guest.new("Bob", 1)]
moments = [Ara5200::Moment.new("19:00", "arrival"), Ara5200::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5200.tasks_done(tasks)}/#{tasks.size} (#{Ara5200.progress(Ara5200.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5200.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5200.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5200.budget_share(195.5, guests.size)}"
puts Ara5200.retrospective(moments, lang)
puts Ara5200.welcome("Allyson", lang)
