# Command-line demo for ARA 4051 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4051"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4051.summary(lang)
puts Ara4051.privacy_note(lang)
puts
puts "== Ideas =="
Ara4051::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4051.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4051.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4051.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4051::Task.new("venue", true), Ara4051::Task.new("cake")]
guests = [Ara4051::Guest.new("Ana", 1, true), Ara4051::Guest.new("Bob", 1)]
moments = [Ara4051::Moment.new("19:00", "arrival"), Ara4051::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4051.tasks_done(tasks)}/#{tasks.size} (#{Ara4051.progress(Ara4051.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4051.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4051.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4051.budget_share(195.5, guests.size)}"
puts Ara4051.retrospective(moments, lang)
puts Ara4051.welcome("Allyson", lang)
