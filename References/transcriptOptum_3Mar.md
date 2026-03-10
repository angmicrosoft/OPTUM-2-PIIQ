Working with you on the Optum to the use case wherein we might want to delve a little deeper into shipping this use case and then the data sets and the dashboards and all this stuff.

Pinki Dutta 0 minutes 20 seconds

One quick thing, while the access part is being set up, I do see that you have your repo in git. Do you want our git handles as well or?

Pinki Dutta 0 minutes 33 seconds

Because I didn't see that being requested for. So do we want to do the entire this use case deployment or whatever we do in your git repo?

Pinki Dutta 0 minutes 49 seconds

Would that be a good better option?

**SB**

**S B, Bharath**

0 minutes 53 seconds0:53

S B, Bharath 0 minutes 53 seconds

Yeah, I think our environment would be better, Pinki.

**Pinki Dutta**

0 minutes 56 seconds0:56

Pinki Dutta 0 minutes 56 seconds

Fantastic. So in that case, do you want to to us to reply with our git handles on top of what Jyothi has shared with you?

**Mark D'Souza**

1 minute 10 seconds1:10

Mark D'Souza 1 minute 10 seconds

Thank you. I think they use GitHub Enterprise. So once your accounts get set up, the accounts that are created in Optum should be the ones through which you are using their GitHub Enterprise. Is that right, Bharath?

**SB**

**S B, Bharath**

1 minute 12 seconds1:12

S B, Bharath 1 minute 12 seconds

Enterprise GitW.

S B, Bharath 1 minute 23 seconds

That's correct, yeah.

**Mark D'Souza**

1 minute 25 seconds1:25

Mark D'Souza 1 minute 25 seconds

So your personal handles will not apply in this case because they didn't get up in the place.

S B, Bharath 10 minutes 5 seconds

Groups of reports. So for example, shipment is something one of the facts which is driving, let's say 5 reports altogether. So switch is one of the important reports I would say, which is driven by the shipment data set.

S B, Bharath 10 minutes 25 seconds

And in this dashboard we will get the mapping of reports to the data sets as well, which we are already trying to gather that inputs. And so in this group of reports, the questions can be directed on any of those.

S B, Bharath 10 minutes 44 seconds

Report data set. So we need to be able to answer. For example, this one is like this report says the patient. What are the number of patients who switched from one drug to another? So it is like gaining the market and also losing out on the market.

10:58

10 minutes 58 seconds

Mhm.

**SB**

**S B, Bharath**

11 minutes 3 seconds11:03

S B, Bharath 11 minutes 3 seconds

Both are listed here. So the reasoning of why that happened and all those things is the deeper insight. I think that that they will be like able to answer from this particular copilot that we are planning to. So embedding the copilot here itself and.

S B, Bharath 11 minutes 23 seconds

Asking those questions against why there was a a loss of or so many patients. Yep. Bridge, you have a question? Yeah.

**Brij Singh (ISE (he/him))**

11 minutes 32 seconds11:32

Brij Singh (ISE (he/him)) 11 minutes 32 seconds

There's more like causality for why such a loss or why such a gain, but there's not enough data on at least here to to get to that point and the data must be in data lakes, Delta lake somewhere, right?

**SB**

**S B, Bharath**

11 minutes 41 seconds11:41

S B, Bharath 11 minutes 41 seconds

Exactly.

S B, Bharath 11 minutes 47 seconds

Exactly.

**Brij Singh (ISE (he/him))**

11 minutes 49 seconds11:49

Brij Singh (ISE (he/him)) 11 minutes 49 seconds

Um, So what are all dimensions of that data? What all information is available? I guess you know.

**SB**

**S B, Bharath**

11 minutes 57 seconds11:57

S B, Bharath 11 minutes 57 seconds

That is what? Yeah, yeah, we are collecting that inputs, which yeah, all the which associated with that star schema, right? So that is what we are collecting.

**Brij Singh (ISE (he/him))**

12 minutes 1 second12:01

Brij Singh (ISE (he/him)) 12 minutes 1 second

OK, K Mark.

Brij Singh (ISE (he/him)) 12 minutes 4 seconds

Oh.

Brij Singh (ISE (he/him)) 12 minutes 6 seconds

Right, right.

Brij Singh (ISE (he/him)) 12 minutes 10 seconds

Mark.

**Mark D'Souza**

12 minutes 11 seconds12:11

Mark D'Souza 12 minutes 11 seconds

Yeah, yes.

**SB**

**S B, Bharath**

12 minutes 12 seconds12:12

S B, Bharath 12 minutes 12 seconds

So this was just a from the questions that I uh was explaining about. Yeah, one example.

**Mark D'Souza**

12 minutes 19 seconds12:19

Mark D'Souza 12 minutes 19 seconds

Yeah, just on a related note to what Brij asked, see, typically the causality question is always very tough because there could be multiple influencing factors, right? And it'll be difficult for a algorithm or anything that directly to pinbound what was the real root cause.

Mark D'Souza 12 minutes 37 seconds

What you can only establish is to say like, OK, these factors influenced it. Now what caused it? No one knows. And that even human, by the way, cannot actually forget about AI or anything like that, right? Even humans struggle to figure out what the root cause is. But they can say, OK, when this thing kind of thing happened, these were the things I found that influenced.

Mark D'Souza 12 minutes 56 seconds

Right. So there is a concept of key influencers which you can look at to see in terms of, OK, if this was the end result, what were the key influencers or factors that influenced it and try and establish patterns that when this outcome happens, these were the things that have preceded it which resulted in this outcome.

**Brij Singh (ISE (he/him))**

12 minutes 57 seconds12:57

Brij Singh (ISE (he/him)) 12 minutes 57 seconds

Right.

Pinki Dutta 21 minutes 52 seconds

Arise at the end of our discussions before we embark into the hackathon.

**SB**

**S B, Bharath**

22 minutes 1 second22:01

S B, Bharath 22 minutes 1 second

Yeah.

**Pinki Dutta**

22 minutes 4 seconds22:04

Pinki Dutta 22 minutes 4 seconds

So Thursday. Yeah. OK, go ahead, please.

**SB**

**S B, Bharath**

22 minutes 4 seconds22:04

S B, Bharath 22 minutes 4 seconds

Yeah, let me.

S B, Bharath 22 minutes 7 seconds

So yeah, these questions would help. Like if you have any search pointed questions, right, we can reach out to this specific team and gather those details too. So we both me and Varun.

S B, Bharath 22 minutes 24 seconds

And are trying to collect all the required info plus whatever questions you may have that would help by Thursday we can collect such info as well.

**Pinki Dutta**

22 minutes 34 seconds22:34

Pinki Dutta 22 minutes 34 seconds

Yeah.

Pinki Dutta 22 minutes 37 seconds

I'll I'll take your e-mail addresses if you have them from Jyothi and we'll we'll put all this questions. Mark, you wanted to mention something.

**Mark D'Souza**

22 minutes 50 seconds22:50

Mark D'Souza 22 minutes 50 seconds

Actually I just ended up typing it. So Bharath in addition to the star schema that Bridge requested for which will be useful. Also if you can send us that document which you just showed us right the question so that we get a sense of the kind of questions that your end users have prioritized.

Mark D'Souza 23 minutes 7 seconds

That will also be helpful.

**SB**

**S B, Bharath**

23 minutes 9 seconds23:09

S B, Bharath 23 minutes 9 seconds

Absolutely, sure.

**Mark D'Souza**

23 minutes 11 seconds23:11

Mark D'Souza 23 minutes 11 seconds

Thanks.

**Pinki Dutta**

23 minutes 15 seconds23:15

Pinki Dutta 23 minutes 15 seconds

So I'll put that as a point also in in the questions to share this document along with the the schema and then I think we can finalize the text add on Thursday.

**Mark D'Souza**

23 minutes 30 seconds23:30

Mark D'Souza 23 minutes 30 seconds

Yeah. One other thing, I think in terms of your landscape, I know you mentioned that RBI is only one, but you also use other things like Tableau and all, right?

**SB**

**S B, Bharath**

23 minutes 42 seconds23:42

S B, Bharath 23 minutes 42 seconds

We do, but for this specific requirement, it's only Power BI.

**Mark D'Souza**

23 minutes 47 seconds23:47

Mark D'Souza 23 minutes 47 seconds

OK, good. Because that was what we were going to suggest is like just focusing only on Pavi for the purpose of the hackathon. So that's that's good. We are in in alignment there. Also give us a scale like I know you're gonna send us the star schema separately, but just give us a scale of the.

Mark D'Souza 24 minutes 4 seconds

Volume of tables that we're looking at and the like the complexity.

Mark D'Souza 24 minutes 12 seconds

Currently of the data sets, just give us a feel of that.

**SB**

**S B, Bharath**

24 minutes 12 seconds24:12

S B, Bharath 24 minutes 12 seconds

Yes.

S B, Bharath 24 minutes 16 seconds

OK, so yeah, I think we can better explain once we collect all the data that we have. At this point, the underlying data set that I was saying using which the schema is built, the star schema is built, that I can.

S B, Bharath 24 minutes 34 seconds

Uh, tell you how much we have ours.

S B, Bharath 24 minutes 44 seconds

Yeah, essentially we have 12 tables out of which that star schema is built, but we have associated dimensions as well. These are the 12 important tables I would say, and there are certain associated 12 fact tables, yes.

**Mark D'Souza**

24 minutes 58 seconds24:58

Mark D'Souza 24 minutes 58 seconds

So 12 fact tables.

**Brij Singh (ISE (he/him))**

25 minutes25:00

Brij Singh (ISE (he/him)) 25 minutes

Are you sharing your screen?

**Mark D'Souza**

25 minutes 2 seconds25:02

Mark D'Souza 25 minutes 2 seconds

OK.

**SB**

**S B, Bharath**

25 minutes 4 seconds25:04

S B, Bharath 25 minutes 4 seconds

No. Oh, let me share.

**Mark D'Souza**

25 minutes 7 seconds25:07

Mark D'Souza 25 minutes 7 seconds

OK, 12 fact tables and how many dimensions roughly?

**SB**

**S B, Bharath**

28 minutes 36 seconds28:36

S B, Bharath 28 minutes 36 seconds

I think this time works for me. How about you Varam?

**MK**

**Mudragada, Varun Krishna**

28 minutes 41 seconds28:41

Mudragada, Varun Krishna 28 minutes 41 seconds

Yeah, yeah, this time works.

**Pinki Dutta**

28 minutes 44 seconds28:44

Pinki Dutta 28 minutes 44 seconds

So we would also want to extend this invite to your other teams who would be coming or who would be participating in the Hat. So we'll send this invite to you and you can extend the invite to the other team members.

**MK**

**Mudragada, Varun Krishna**

29 minutes29:00

Mudragada, Varun Krishna 29 minutes

Yeah, that makes sense.

Mudragada, Varun Krishna 29 minutes 1 second

Sure.

**Pinki Dutta**

29 minutes 2 seconds29:02

Pinki Dutta 29 minutes 2 seconds

Yeah. So, yeah, once you have the all the information, we discuss this in details and we'll also bring two or three more of our team members along with the data scientist. So we have, you know, a more fruitful discussion and we finalize some things.

Pinki Dutta 29 minutes 18 seconds

I'll try to accumulate all the collect all the questions that we discussed now and then share it with you. Please add from your end and then we can have a working document with all those questions, questions answered and stuff as a as a reference point.

**SB**

**S B, Bharath**

29 minutes 39 seconds29:39

S B, Bharath 29 minutes 39 seconds

Sure, yeah.

**Mark D'Souza**

29 minutes 39 seconds29:39

Mark D'Souza 29 minutes 39 seconds

Jyothi, before we Jyothi, before we wrap up, can you just flash the list of team members for this particular team so that we can just cross check with Bharath and Varun whether we have the right set?

**Pinki Dutta**

29 minutes 51 seconds29:51

Pinki Dutta 29 minutes 51 seconds

Yeah, yeah.

**Jyothi Kulkarni**

29 minutes 55 seconds29:55

Jyothi Kulkarni 29 minutes 55 seconds

It was given by Bharath only so, but just all of us are on the same page.