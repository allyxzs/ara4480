# Command-line demo for ARA 4480 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4480"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4480.summary(lang)
puts Ara4480.privacy_note(lang)
puts
puts "== Ideas =="
Ara4480::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4480.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4480.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4480.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4480::Task.new("venue", true), Ara4480::Task.new("cake")]
guests = [Ara4480::Guest.new("Ana", 1, true), Ara4480::Guest.new("Bob", 1)]
moments = [Ara4480::Moment.new("19:00", "arrival"), Ara4480::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4480.tasks_done(tasks)}/#{tasks.size} (#{Ara4480.progress(Ara4480.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4480.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4480.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4480.budget_share(195.5, guests.size)}"
puts Ara4480.retrospective(moments, lang)
puts Ara4480.welcome("Allyson", lang)
