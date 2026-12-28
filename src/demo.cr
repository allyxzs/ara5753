# Command-line demo for ARA 5753 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5753"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5753.summary(lang)
puts Ara5753.privacy_note(lang)
puts
puts "== Ideas =="
Ara5753::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5753.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5753.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5753.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5753::Task.new("venue", true), Ara5753::Task.new("cake")]
guests = [Ara5753::Guest.new("Ana", 1, true), Ara5753::Guest.new("Bob", 1)]
moments = [Ara5753::Moment.new("19:00", "arrival"), Ara5753::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5753.tasks_done(tasks)}/#{tasks.size} (#{Ara5753.progress(Ara5753.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5753.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5753.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5753.budget_share(195.5, guests.size)}"
puts Ara5753.retrospective(moments, lang)
puts Ara5753.welcome("Allyson", lang)
