{-# LANGUAGE DataKinds #-}
{-# LANGUAGE OverloadedStrings #-}

-- | Integration smoke-test for the circuits substrate.
--
-- Importing one representative module from each substrate package proves that
-- the whole set compiles and links together.
module Trystero (greenLights) where

import Chart ()
import Circuit.Channel (Moore)
import Circuit.Chu (Chu, ChuUnit)
import Circuit.Diff.Circuit qualified as CDD
import Circuit.Inference.Prob ()
import Circuit.LLM.GPT ()
import Circuit.Learn.Para ()
import Circuit.Log (LogConfig, defaultLogConfig)
import Circuit.Logics ()
import Circuit.Mat (Mat)
import Circuit.Meter (Meter)
import Circuit.PCA ()
import Circuit.Parser (Parser, These, char, runParserIdentity)
import Circuit.Post (OPost (..), Post, closePost)
import Circuit.Prob ()
import Circuit.RL.Bellman (backup)
import Circuit.STM (Queue)
import Circuit.Stats (ma, scan)
import Circuit.SysL ()
import Circuit.Uniform.StringDiagram ()
import Data.FormatN ()
import Data.Functor.Identity (Identity)
import Data.Proxy (Proxy (..))
import Data.Text (Text)
import FreeAgent.Bus ()
import MarkupParse ()
import Net ()
import NumHask.Array (Array, array)
import NumHask.Prelude (one)
import NumHask.Space (Point (..))
import Numeric.Natural (Natural)
import Prettychart ()

greenLights :: IO ()
greenLights = do
  putStrLn "numhask: green"
  print (one :: Int)
  putStrLn "circuits-diff: green"
  print (Proxy :: Proxy (CDD.Diff Double Double))
  putStrLn "numhask-space: green"
  print (Point 1 2 :: Point Int)
  putStrLn "numhask-array: green"
  print (array [2, 2] [1, 2, 3, 4] :: Array Int)
  putStrLn "circuits-stats: green"
  print (scan (ma 0.1) [1, 2, 3 :: Double])
  putStrLn "circuits-stm: green"
  print (Proxy :: Proxy (Queue Int))
  putStrLn "circuits: green"
  print (Proxy :: Proxy (Moore (,) Double (->) Double Double))
  putStrLn "circuits-diagrams: green"
  putStrLn "circuits-mat: green"
  print (Proxy :: Proxy (Mat Double () ()))
  putStrLn "circuits-parser: green"
  print (runParserIdentity (char 'a' :: Parser Identity String Char Char) "abc" :: These Char String)
  putStrLn "circuits-pca: green"
  putStrLn "circuits-prob: green"
  putStrLn "circuits-llm: green"
  putStrLn "circuits-log: green"
  print (defaultLogConfig :: LogConfig)
  putStrLn "circuits-meter: green"
  print (Proxy :: Proxy (Meter Identity () () ()))
  putStrLn "circuits: Post green"
  print (closePost 0 (OPost ["substrate"] ["agent"] [] "hello") :: Post Natural [] Text Text)
  putStrLn "circuits-chu: green"
  print (Proxy :: Proxy (Chu Bool (ChuUnit Bool) (ChuUnit Bool)))
  putStrLn "chart-svg: green"
  putStrLn "circuits-inference: green"
  putStrLn "circuits-learn: green"
  putStrLn "circuits-rl: green"
  print (backup (\s -> fromIntegral s :: Double) (\_ s -> s + 1) 0.5 () (\s -> fromIntegral s) (2 :: Int))
  putStrLn "formatn: green"
  putStrLn "free-agent: green"
  putStrLn "circuits-logics: green"
  putStrLn "markup-parse: green"
  putStrLn "circuits-net: green"
  putStrLn "prettychart: green"
  putStrLn "circuits-sysl: green"
