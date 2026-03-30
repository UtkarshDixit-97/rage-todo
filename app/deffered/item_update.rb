    class ItemUpdate
      include Rage::Deferred::Task

      def perform(item)
          # background work
          puts "Processing item #{item.id}"
          sleep 10

          item.update(content: 'updated from Deferred')
      end
    end
