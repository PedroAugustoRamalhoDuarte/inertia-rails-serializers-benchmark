# frozen_string_literal: true

require_relative "../config/environment"
require "benchmark"

# Classe para simular um controlador e requisição em benchmarks
class MockController
  def initialize(serializer_name, post)
    @serializer_name = serializer_name
    @post = post
    @configuration = InertiaRails::Configuration.default
    @inertia_shared_data = {}
  end

  def inertia_configuration
    @configuration
  end

  def inertia_shared_data
    @inertia_shared_data
  end

  def inertia_view_assigns
    case @serializer_name
    when :alba
      { post: AlbaPostResource.new(@post).serialize }
    when :ams
      { post: PostSerializer.new(@post).as_json }
    when :panko
      { post: PankoPostSerializer.new.serialize(@post) }
    when :oj
      { post: OjPostSerializer.one(@post) }
    else
      { post: @post.as_json }
    end
  end

  def controller_path
    "posts"
  end

  def action_name
    "show"
  end

  def session
    {}
  end
end

class MockRequest
  def initialize
    @headers = {}
  end

  def headers
    @headers
  end

  def original_fullpath
    "/posts/1"
  end
end

class MockResponse
  def initialize
    @headers = {}
    @status = 200
  end

  def headers
    @headers
  end

  def set_header(key, value)
    @headers[key] = value
  end

  def status
    @status
  end
end

# Método para executar o benchmark
def run_benchmark(runs: 1000)
  # Carregamos um post com seus comentários
  post = Post.includes(:comments).first

  # Definimos os serializadores a serem testados
  serializers = [ :alba, :ams, :panko, :oj ]

  # Executamos o benchmark
  # puts "\n=== BENCHMARK RESULTS (#{runs} runs each) ===\n\n"

  # Benchmark.bmbm do |x|
  #   serializers.each do |serializer_name|
  #     x.report(serializer_name.to_s) do
  #       runs.times do
  #         controller = MockController.new(serializer_name, post)
  #         request = MockRequest.new
  #         response = MockResponse.new
  #         render_method = ->(options) { options[:json] || options[:template] }

  #         renderer = InertiaRails::Renderer.new(
  #           true,
  #           controller,
  #           request,
  #           response,
  #           render_method
  #         )

  #         # Só precisamos chamar page, que é onde a serialização ocorre
  #         renderer.send(:page)
  #       end
  #     end
  #   end
  # end

  # Benchmark IPS (requisições por segundo)
  puts "\n=== BENCHMARK IPS (iterations per second) ===\n\n"

  Benchmark.ips do |x|
    x.config(time: 5, warmup: 2)

    serializers.each do |serializer_name|
      x.report(serializer_name.to_s) do
        controller = MockController.new(serializer_name, post)
        request = MockRequest.new
        response = MockResponse.new
        render_method = ->(options) { options[:json] || options[:template] }

        renderer = InertiaRails::Renderer.new(
          true,
          controller,
          request,
          response,
          render_method
        )

        renderer.send(:page)
      end
    end

    x.compare!
  end
end

# Executamos o benchmark se este arquivo for executado diretamente
if __FILE__ == $PROGRAM_NAME
  run_benchmark
end
