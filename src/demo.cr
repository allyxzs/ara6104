# Command-line demo for ARA 6104 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6104"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6104.summary(lang)
puts Ara6104::FUNC[lang]
puts Ara6104.privacy_note(lang)
puts
puts "== Ideas =="
Ara6104::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6104.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6104.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6104.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6104.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6104.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6104.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6104.collection_progress(18, 24)}%"
tasks = [Ara6104::Task.new("bookings", true), Ara6104::Task.new("pack")]
records = [Ara6104::Record.new("beach kit", 1, true), Ara6104::Record.new("documents", 1)]
moments = [Ara6104::Moment.new("09:00", "start"), Ara6104::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6104.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6104.checked_count(records)}/#{records.size}"
puts Ara6104.retrospective(moments, lang)
