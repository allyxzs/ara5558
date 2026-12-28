# Command-line demo for ARA 5558 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5558"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5558.summary(lang)
puts Ara5558.privacy_note(lang)
puts
puts "== Ideas =="
Ara5558::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5558.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5558.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5558.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5558::Task.new("venue", true), Ara5558::Task.new("cake")]
guests = [Ara5558::Guest.new("Ana", 1, true), Ara5558::Guest.new("Bob", 1)]
moments = [Ara5558::Moment.new("19:00", "arrival"), Ara5558::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5558.tasks_done(tasks)}/#{tasks.size} (#{Ara5558.progress(Ara5558.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5558.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5558.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5558.budget_share(195.5, guests.size)}"
puts Ara5558.retrospective(moments, lang)
puts Ara5558.welcome("Allyson", lang)
