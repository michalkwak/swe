# Week 5, Exercise 5

## What observations did Copilot make about your code?

It said that "Approval recommended" and that there are no open issues. It observed that the code got broken down into dedicated methods, simplified score handling and updated the .gitignore (I deliberately added uv.lock).

## Were the proposed changes good?

Yes, they were exactly what I've done and what I wrote in the PR description.

## How useful did you find the review by Copilot?

This was a pretty small PR so a human could also review it but I still found it helpful. I defintely see the utility in it.

## Did Copilot notice anything that you would have missed? And did it miss anything essential?

It didn't miss anything when it comes to listing the changes themselves.  However, it didn't raise any questions about uv.lock being added to the .gitignore.

## How did Copilot's comments compare to the same feedback given by a teammate? What should you consider when giving feedback when the viewer is a human?

The problem is that the review was still quite shallow. It didn't question any decisions that a human probably would. As I mentioned earlier, it didn't question the uv.lock addition which a teammate would definitely spot. A conversation with a human would go into more detail about the PR.