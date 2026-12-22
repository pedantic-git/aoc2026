#!/usr/bin/env ruby

require 'ruby-graphviz'

class Lights
  
  attr_reader :instructions, :g, :nodes

  def initialize(instructions)
    @instructions = instructions
    @g = GraphViz.new(:G, 
      type: :digraph, 
      layout: :sfdp, 
      overlap_scaling: 20,
      normalize: true,
    )
    @nodes = {}
    draw_graph
    g.output(png: "06/graph.png")
  end

  private

  def get_node(x) = nodes[x] ||= g.add_node(x, style: :filled, fillcolor: color(x))

  def draw_graph
    instructions.each do |i|
      l,r = i.chomp.split('-')
      l = get_node(l)
      r = r.split(',').map {get_node(it)}
      r.each { g.add_edge(l, it, dir: :none) }
    end
  end

  def color(x)
    case x
    when '1'
      'red'
    when '2'
      'green'
    when '3'
      'blue'
    when '2026'
      'purple'
    else
      'lightgrey'
    end
  end
end

Lights.new(ARGF.readlines)
