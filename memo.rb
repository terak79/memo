require "csv" # CSVファイルを扱うためのライブラリを読み込んでいます

puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"

memo_type = gets.to_i # ユーザーの入力値を取得し、数字へ変換しています

# if文を使用して続きを作成していきましょう。
# 「memo_type」の値（1 or 2）によって処理を分岐させていきましょう。cat 
if memo_type == 1
    puts "拡張子を除いたファイル名を入力してください"
    filename = gets.chomp
    puts "メモしたい内容を入力してください"
    puts "入力が終わったら、Ctrl + Dを押してください"
    content = readlines.join 
    CSV.open("#{filename}.csv", "w") do |csv|
        csv << [content] 
    end
elsif memo_type == 2    
   puts "編集したいファイル名を入力してください"
    filename = gets.chomp
    puts "追加でメモしたいことがあれば入力してください"
    puts "入力が終わったら、Ctrl + Dを押してください"
    content = readlines.join 
    CSV.open("#{filename}.csv", "a") do |csv| 
        csv << [content] 
    end
else
     puts "不正な値が入力されました。"
end
