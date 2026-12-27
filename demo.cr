# Command-line demo for ARA 5328 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5328"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5328.summary(lang)
puts Ara5328.privacy_note(lang)
puts
puts "== Ideas =="
Ara5328::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5328.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5328.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5328.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5328::Task.new("venue", true), Ara5328::Task.new("cake")]
guests = [Ara5328::Guest.new("Ana", 1, true), Ara5328::Guest.new("Bob", 1)]
moments = [Ara5328::Moment.new("19:00", "arrival"), Ara5328::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5328.tasks_done(tasks)}/#{tasks.size} (#{Ara5328.progress(Ara5328.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5328.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5328.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5328.budget_share(195.5, guests.size)}"
puts Ara5328.retrospective(moments, lang)
puts Ara5328.welcome("Allyson", lang)
