module AirTable
  module Internal

    #
    # Utilties class which providers class methods which are used in various
    # places through-out the code base.
    # 
    # Developer Notes
    # These could be used from other packages but they are so compact it felt
    # silly to do so at the moment
    class Utilities
      class << self

        def find_or_default_from_hash(hash, search, default: nil)
          split_search = search.split('.')

          to_return = hash
          split_search.each do |s|
            return default unless to_return.key?(s)
  
            to_return = to_return[s]
          end
  
          return to_return
        end

        ##
        # Transforms all of the hashes keys to use strings rather than
        # symbols. 
        def stringify_hash_keys(hash, deep: false)
          unless deep
            hash.transform_keys { |k| Symbol === k ? k.name : k.to_s }
          else 
            _deep_transform_hash_keys(hash) { |k| Symbol === k ? k.name : k.to_s }
          end
        end

        ##
        # Transforms all of the hashes keys to use symbols rather than
        # strings.
        def symbolize_hash_keys(hash, deep: false)
          unless deep
            hash.transform_keys { |key| key.to_sym rescue key }
          else 
            _deep_transform_hash_keys(hash) { |key| key.to_sym rescue key }
          end
        end

        def _deep_transform_hash_keys(object, &block)
          if object.is_a?(Hash)
            to_return = {}
            object.each do |k, v|
              to_return[yield(k)] = _deep_transform_hash_keys(v, &block)
            end
  
            return to_return
          elsif object.is_a?(Array)
            object.map { |v| _deep_transform_hash_keys(v, &block) }
          else
            return object
          end
        end

        ##
        # Parameterizes the string which is passed. This will replace any
        # spaces with the provided seperator (Default: _) and downcase
        # the result unless preserve_case is provided
        def parameterize_string(str, separator: '_', preserve_case: false)
          result = str.to_s.dup

          result.gsub!(/[^a-zA-Z0-9\-]+/, separator)
          result.downcase! unless preserve_case

          result
        end
      end
    end
  end
end