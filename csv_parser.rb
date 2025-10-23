# frozen_string_literal: true
require 'csv'
require 'bigdecimal'
require 'time'

class CSVParser
  def parse_csv_stream(file_path, casters)
    CSV.foreach(file_path, headers: true, liberal_parsing: true) do |row|
      row.to_h.each do |key, value|
        next unless casters.key?(key)

        caster = casters[key]
        begin
          case caster
          when :int
            row[key] = Integer(value)
          when :decimal
            row[key] = Float(value)
          when :time
            row[key] = Time.parse(value)
          end
        rescue ArgumentError, TypeError
          row[key] = value
        end
      end
      yield row
    end
  end

end
