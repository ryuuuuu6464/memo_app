require "csv"
loop {
  puts "1 (新規でメモを作成する) 2 (既存のメモを編集する)"
  selected_number = gets.to_i
  if selected_number == 1
    puts "拡張子を除いたファイル名を入力"
    title = gets.chomp
    file_name = "#{title}.csv"
    if File.exist?(file_name)
      puts "同じ名前のファイルが存在します"
      next
    end
    puts "メモしたい内容を記入してください"
    puts "完了したらCtrl + Dをおします"
    content = STDIN.read
    CSV.open("#{title}.csv", "w") do |memo_file|
      memo_file.<<([content])
    end
    puts "メモを保存しました"
    break
  elsif selected_number == 2
    puts "拡張子を除いたファイル名を入力"
    title = gets.chomp
    file_name = "#{title}.csv"
    if File.exist?(file_name)
      puts "追記したい内容を記入してください"
      puts "完了したらCtrl + Dをおします"
      content = STDIN.read
      CSV.open(file_name, "a") do |memo_file|
        memo_file.<<([content])
      end
      puts "メモを追記しました"
      break
    else
      puts "その名前のメモは存在しません"
      next
    end
  else
    puts "1か2を入力してください"
  end
}