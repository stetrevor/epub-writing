{-# LANGUAGE OverloadedStrings #-}
module Book.Journal_2026_01_07 where

import Xml (Xml(..), attrs, Element)
import Book.Xmls (tpl)
import Data.Text as T
import Control.Monad.Trans.State (State, get, put, evalState)

journal_2026_01_07 :: Xml repr => repr Element
journal_2026_01_07 = addAnchors x
  where
    x = tpl "Journal" (
      element "body" .> element "section" .> (
          title "How and What to Journal?"
        # p "Recently I just read it might be a good idea to keep a journal. I have thought about it before, and tried several times. But I usually just stopped. I didn't know why. But what I read about it this time might help."
        # (p2 .> string "Basically, this journal mentioned in the book " # em "The Joy of Compounding" # string " is a decision journal. It means that all the important decisions are jotted down, along with the reasons that reach those decisions. So that we can come back later and learn our lesson. I think this is a splendid idea. And I think I should start one also.")
        # heading "The Decision to Go to Law School"
        # (p2 .> string "This came quite in coincidence. I was reading a book called " # em "Horsense" # string ", and it talked about something that drew my attention. In the book, it says that many of the presidents and CEOs of Fortune 500 companies are actually lawyers. They are not MBA graduates, nor know anything about the making of any of the products the company makes. It really shocked me. Granted, the book was written in 1990, but I still think it's valid. But even then I really didn't think about going to law school at all. Because all this time, Steven and I have been working on getting me a bachelor's degree and getting Steven a MBA. I guess I better get on those decisions also.")
        # heading "The Decision to Get Degrees for Steven and I"
        # p "This happened quite unexpectedly. Earlier in 2025, Steven applied for a job at an international school. The interview went well. We both thought there was a good chance that he will get it. But in the end, it didn't work out. After inquiring the agent, we found out it's a problem with not having the right credentials. But the said credential was very limiting in its use. So we decided not to persue it. But we wanted to do something to improve the odds at getting a better job for Steven. But since Steven already has a PhD, we weren't sure exactly what to do. "
        # (p2 .> string "During the summer last year, I started reading a book called " # em "Learn To Earn" # string ", and it really got me interested in finance. So I decided to study in a formal course. ")
        # heading "Ah, The Decision to Study Finance Formally"
        # p "From time to time I read books about finance. I have applied some of things I learned with some sucess. So I really wanted to learn more. I tried to research the best books around, but those books are scarce and hard to find. Eventually, I decided I will go to school to study. "
        # p "I studied in university for four years without a degree. I thought another degree would have taken too long, and I just don't have another four years. I wanted to have qualification, and fast. (This is an inaccurate assumption to say the least.) I searched for qualifications in finance and came upon CFA. It's the other half of a CPA, but more universal. After reading about the career oppunities and the course outlook, I was quite sure it would be a good choice. "
        # p "I quickly paid for the Level I course and test fees. With one caveat that bothered me somewhat. A bachelor degree is required, but I don't have one from China. But a few years ago, I attended a school called Commonwealth Open Univeresity and got a degree there. I was quite satifised with it until the year before when we went to the office to inquire about getting Steven permanent residency. "
        # p "The worker there said the easier way is to verify Steven's PhD degree and that's all that's needed. But when I looked it up on the website for verification, it wasn't listed. I was a little bothered at the time. But I didn't think too much about it, because Steven qualifies also by his tax bracket. All we needed to do is for him to pay enough tax every year for four years. At the time I thought, \"Ah, just two more years to go. We are not in a hurry anyway.\" But the issue with the degree will comeback and haunt us again. "
        # p "After I started the CFA courses, Steven got more serious about getting more credentials. So we decided to do researches on what to do next. But frankly, I thought an MBA would do the trick. I mean, everywhere you go, you see people in senior management has MBA attached to their names. And that's where I want Steven to be, senior management. So we researched all the online MBA programs and Steven applied to some of them. "
        # p "Everything would still be just fine until one day I asked about one of the schools Steven applied to. Amongst all the reason he was rejected, they pointed out that Steven's degrees were not accredited. With all the prior suspicions, I decided to look it up. It turns out that Commonwealth Open University is a degree mill. And there was a case of people getting fired over having degree from it. I was shocked and streed out because now I don't know what to do. "
        # p "The only option now seems to be to get a real degree from the US. But Steven never finished his degree either. So the first step is to finish his degree. "
        # p "After some research, we found out that Troy University has online courses that Steven can take to finish his degree. And it will take roughly six months. "
        # heading "The Decision for Me to Go Back to School"
        # p "One of the things we found out during this research is that even I can get a degree in the US, and my credits in China would be transferable. It got me excited, particularly because schools like Purdue Global offers excel tracks that can fasttrack the degree. And those are accredited schools. The other thing was way more unplesant, which I will probably come back to in the future. That is the student loan debt Steven accumulated over the years. "
        # p "I was way past the window of oppotunity to finish my degree in China. A hindsight that causes me some regret that I didn't think I would have ever. It happened just recently, when I was getting my college transcript. It turned out that I have just five courses to finish the degree. And I had the five years right after I left the university to finish it, which I didn't know. But I never thought about asking to finish it. It would have been shame and embarassment that kept me from doing it. For a long time I thought I could never get a degree again, until now. "
        # p "With those newfound information, I thought it best to get degrees for the both of us right away. And with degrees, we have the option to go to US and work. "
        # p "We decided Purdue Global is the right school for me. We compared the fees, class format, and the time it will take to get the degree. The Cybersecurity major, however, came more casually. One of the things we looked was the employment report of the schools. And I saw that cybersecurity major makes a lot more money than most of the other majors. So I said that's the one I want. Plus, I have a big interest in technology. "
        # heading "From MBA to Law School"
        # p "When we were looking around what oppotunities are available, there was always this thought at the back of my head. Is it a bit late for Steven? He is in his fifties now. And there are so many elective directions to choose from. I don't think finance or business would be great. Steven didn't enjoy math very much. HR would be a good direction. "
        # p "But becoming a lawyer is a little different. There are three MBA graduates to every one lawyer. Less is better. Lawyers have more competitive edge here. And being in the profession of law doesn't seem to stop people from doing anything. They can work in IT, they can be in management or finance. So I think it would be a good option. "
        # p "So the switch from MBA to law school seems to make sense. Law school might costs a little more. But I might be able to start soon as I have over ninty credits. It will be ideal if Steven can get Federal Aid for his schooling. "
        ))
    ts n s = element n .> string s
    ti n i s = element n .@ attrs [("id", i)] .> string s

    title = ts "h1"
    p = ts "p"
    p2 = element "p"
    heading = ti "h2" idmark
    em = ts "em"

idmark :: Text
idmark = "__process_to_sequential_id__"

anchor :: Int -> Text
anchor n = "page-anchor" <> T.pack (show n)

newtype R repr a = R { unR :: State Int (repr a) }

instance Xml repr => Xml (R repr) where
  doc e = R $ unR e >>= return . doc
  a # b = R $ liftA2 (#) (unR a) (unR b)
  a .> b = R $ liftA2 (.>) (unR a) (unR b)
  a .@ b = R $ liftA2 (.@) (unR a) (unR b)
  a .= b = R $ liftA2 (.=) (unR a) (unR b)
  element = R . return . element
  attribute = R . return . attribute
  value s
    | s == idmark = R $ do
      i <- get
      put (i + 1)
      return (value (anchor i))
    | otherwise = R $ return (value s)
  string = R . return . string
  empty = R (return Xml.empty)

addAnchors :: R repr a -> repr a
addAnchors e = evalState (unR e) 1
