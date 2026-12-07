import '../utils.dart';
import 'pt1.dart';

class Node {
  String label;
  Vector? position;
  Node(this.label, [this.position]);
  @override int get hashCode => label.hashCode;
  @override String toString() => label;
}

sealed class Relationship {
  Node? resolve();
  List<Node> otherNodes(Node node);
}
class Offset extends Relationship {
  Node start;
  Node end;
  Vector offset;
  Offset(this.start, this.offset, this.end);
  @override Node? resolve() {
    if ((start.position == null) == (end.position == null)) return null;
    else if (start.position == null) {
      start.position = end.position! - offset;
      return start;
    }
    else {
      end.position = start.position! + offset;
      return end;
    }
  }
  @override List<Node> otherNodes(Node node) => [
    if (node != start) start,
    if (node != end) end,
  ];
}
class Between extends Relationship {
  Node start;
  Node midpoint;
  Node end;
  Between(this.start, this.midpoint, this.end);
  @override Node? resolve() { 
    if (
      (start.position != null || end.position != null) &&
      (start.position != null || midpoint.position != null) &&
      (midpoint.position != null || end.position != null) &&
      (start.position == null || midpoint.position == null || end.position == null)
    ) {
      if (midpoint.position == null) {
        midpoint.position = midpointOf(start.position!, end.position!);
        return midpoint;
      }
      else if (start.position == null) {
        start.position = end.position! + ((midpoint.position! - end.position!) * 2);
        return start;
      }
      else {
        end.position = start.position! + ((midpoint.position! - start.position!) * 2);
        return end;
      }
    }
    else {
      return null;
    }
  }
  @override List<Node> otherNodes(Node node) => [
    if (node != start) start,
    if (node != midpoint) midpoint,
    if (node != end) end,
  ];
}

({Map<Node, List<Relationship>> relationships, Node start}) parseInstructions(
  Map<String, List<(Vector?, List<String>)>> instructions
) {
  Map<String, Node> nodes = {};
  Map<Node, List<Relationship>> relationships = {};
  for (MapEntry<String, List<(Vector?, List<String>)>> nodeInstructions in instructions.entries) {
    Node node = nodes.putIfAbsent(nodeInstructions.key, () => Node(nodeInstructions.key));
    for ((Vector?, List<String>) instruction in nodeInstructions.value) {
      if (instruction.$2.isEmpty) {if (instruction.$1 == null) throw StateError(instruction.toString());
        node.position = instruction.$1;
      }
      else if (instruction.$2.length == 1) {if (instruction.$1 == null) throw StateError(instruction.toString());
        Node other = nodes.putIfAbsent(instruction.$2.single, () => Node(instruction.$2.single));
        Relationship relationship = Offset(other, instruction.$1!, node);
        relationships.putIfAbsent(node, () => []).add(relationship);
        relationships.putIfAbsent(other, () => []).add(relationship);
      }
      else {if (instruction.$2.length != 2 || instruction.$1 != null) throw StateError(instruction.toString());
        Node start = nodes.putIfAbsent(instruction.$2.first, () => Node(instruction.$2.first));
        Node end = nodes.putIfAbsent(instruction.$2.last, () => Node(instruction.$2.last));
        Relationship relationship = Between(start, node, end);
        relationships.putIfAbsent(start, () => []).add(relationship);
        relationships.putIfAbsent(node, () => []).add(relationship);
        relationships.putIfAbsent(end, () => []).add(relationship);
      }
    }
  }
  return (relationships: relationships, start: nodes['X']!);
}

Vector part2(({Map<Node, List<Relationship>> relationships, Node start}) args) {
  final (Map<Node, List<Relationship>> relationships, Node start) = (args.relationships, args.start);
  final Set<Node> checking = {};
  void resolvePosition(Node node) {
    if (node.position != null) return;
    checking.add(node);
    for (Relationship relationship in relationships[node] ?? []) {
      Node? resolved = relationship.resolve();
      if (resolved == node) {
        checking.remove(node);
        return;
      }
      else {
        for (Node other in relationship.otherNodes(node).where((other) => !checking.contains(other))) {
          resolvePosition(other);
        }
      }
    }
    if (node.position == null) resolvePosition(node);
  }
  resolvePosition(start);
  return start.position!;
}

void main(List<String> args) {
  run(args.single, part2, (input) => parseInstructions(readInstructions(input)));
}