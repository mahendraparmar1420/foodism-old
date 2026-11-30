import 'package:flutter_feed_reaction/models/feed_reaction_model.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/image_constraint.dart';
import 'package:foodism/Constraint/string_constraint.dart';


final reaction2 = [
  FeedReaction(name: 'LoveLike',
    reaction: Image.asset(
      EmojiWithOutOutline.loveLike,
      width: 40.0,
      height: 40.0,
    ),),
  FeedReaction(name: 'Yummy', reaction: Image.asset(
    EmojiWithOutOutline.yummyTaste,
    width: 40.0,
    height: 40.0,
  ),),

  FeedReaction(
    name: "Chef",
    reaction: Image.asset(
      EmojiWithOutOutline.chef,
      width: 40.0,
      height: 40.0,
    ),
  ),
  FeedReaction(
    name: "Drool",
    reaction: Image.asset(
      EmojiWithOutOutline.drool,
      width: 40.0,
      height: 40.0,
    ),
  ),

  FeedReaction(
    name: "Spicy",
    reaction: Image.asset(
      EmojiWithOutOutline.hotSpicy,
      width: 40.0,
      height: 40.0,
    ),
  ),
];




final treatEmoji = [
  FeedReaction(name: StringConstraint.loveColor,
    reaction: Image.asset(
      TreatEmoji.loveColor,
      width: 40.0,
      height: 40.0,
    ),),
  FeedReaction(name: StringConstraint.amazed, reaction: Image.asset(
    TreatEmoji.amazed,
    width: 40.0,
    height: 40.0,
  ),),

  FeedReaction(
    name: StringConstraint.rock,
    reaction: Image.asset(
      TreatEmoji.rock,
      width: 40.0,
      height: 40.0,
    ),
  ),
  FeedReaction(
    name: StringConstraint.meh,
    reaction: Image.asset(
      TreatEmoji.meh,
      width: 40.0,
      height: 40.0,
    ),
  ),

  FeedReaction(
    name: StringConstraint.oneThousand,
    reaction: Image.asset(
      TreatEmoji.oneThousand,
      width: 40.0,
      height: 40.0,
    ),
  ),
];