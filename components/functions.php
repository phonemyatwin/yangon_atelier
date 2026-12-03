<?php
function get_reading_time($content, $wpm = 200)
{
    // This removes HTML and PHP tags.
    $clean_text = strip_tags($content);
    // This counts how many words are there in a string.
    $words = str_word_count($clean_text);
    // ceil() takes the round-up value, if 2.3, then it takes 3.0, and (int) makes the type casting, which would return 3. max() is to get the min number to roll back if the reading time is 0.
    $minutes = htmlspecialchars(max(1, (int) ceil($words / $wpm)));
    return $minutes . ' min read';
}

function get_initial_name($name)
{
    $words = explode(' ', trim($name));
    // The condition checks if there are more than one word in your provided name, let's assume ["Phone", "Myat", "Win"]. If so, this function take the first two words from your name and slice them to get the first letter of each word. That would be "P" from "Phone" and "M" from "Myat" and return the ouput. If the provided name has only one word, for example ["Daniel"], then the function slice it to get the first two letters which will be "D" and "A".
    $initials = htmlspecialchars(count($words) > 1 ? mb_substr($words[0], 0, 1) . mb_substr($words[1], 0, 1) : mb_substr($name, 0, 2));
    return $initials;
}

function get_created_time($placeholder)
{
    // strtotime() converts the date string into Unix timestamp which is in the form of seconds.
    // Why use this? Because date() only works with timestamp. 
    $timestamp = strtotime($placeholder ?? '');
    // date() turns Unix timestamp into human-readable date string.
    // F is full month name. j is the day of the month without leading 0. Y is four-digit year.
    $time = htmlspecialchars(date('M j, Y \a\t g:i a', $timestamp));
    return $time;
}

function phone_number($numbers)
{
    $trimmed = trim($numbers);
    // preg_mathc() checks whether a string matchs a specified regular expression pattern.
    // This validates the input format to reject characters that aren't allowed.
    if (!preg_match('/^\+?[0-9\s\-()]{7,20}$/', $trimmed)) {
        return null;
    }

    // This normalize the phone number by removing spaces, hyphens, parentheses. +95 (9) 973-383-719 will return +959973383719
    $purified = preg_replace('/[\s\-()]/', '', $trimmed);

    // This validates the resulting number again.
    // The former regex pattern is for internation-style numbers and the latter one is for local-style numbers.
    if (!preg_match('/^(\+?[1-9][0-9]{6,14}|0[0-9]{7,14})$/', $purified)) {
        return null;
    }
    return $purified;
}

function get_line_clamp($content)
{
    $content = strip_tags($content);
    $content = trim($content);
    $content = mb_substr($content, 0, 220);
    $content = htmlspecialchars($content);
    return $content . " ...";
}
