# Command-line demo for ARA 4393 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4393"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4393.summary(lang)
puts Ara4393.privacy_note(lang)
puts
puts "== Ideas =="
Ara4393::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4393.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4393.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4393.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4393::Task.new("venue", true), Ara4393::Task.new("cake")]
guests = [Ara4393::Guest.new("Ana", 1, true), Ara4393::Guest.new("Bob", 1)]
moments = [Ara4393::Moment.new("19:00", "arrival"), Ara4393::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4393.tasks_done(tasks)}/#{tasks.size} (#{Ara4393.progress(Ara4393.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4393.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4393.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4393.budget_share(195.5, guests.size)}"
puts Ara4393.retrospective(moments, lang)
puts Ara4393.welcome("Allyson", lang)
