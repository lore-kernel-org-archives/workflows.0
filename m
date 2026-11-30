Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056256;
	b=Wnm8Eo34NYwAkTJC7YDq82XHxTov/MCmWfEjeqzkCyNxQfwuc+3fwMKqZm/Mz6rabQPI
	 203mzJHYgdlB2YiFbAPCWeHh2BLtpnJwQX8jT0VVKyYtNHwGJsEtkS94k5eI4fEfFJEW0
	 /Z4XoVyd5s5OIIA5pNvp69YNiJTh/bQXjbIdjb4lkPUx1a1T+jIRz6pMdAqXOwjq4sp12
	 MuuzI+ulmoO3F+30AI+I18HlHgM3J7VX1qwOzTSMo+aqYpVhHyXNCMpqNavyEpEeW2C6h
	 0UxmdMyHvqFR/3mw8OkB7tztnyDpIgIsCWUJibbRnmPz+wikJW2UQKs9qUGOBMQijpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056256;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6AKHEqfh3ChZT1Lqt/aKPbtghQCP7VKsYjNdPN7EQmw=;
	b=4Y0XlW1hYLotsp0XRRSpC6t2gjvSWfc83ABy+oMdFRokdoJApAhC7u7jTTlu7uk5/yFI
	 knFNcP6bdKZyCUXCNkcP2vMDM10ukqGIWwZWvnrE4GxDWVleYIOksuXeaVJxUOZLdxbOt
	 w7KkLlFv2qIn1E7iUB2sF0u14jaqpGy778Iew+iInniz35G3fSKax3zNaOm7Tf9aGhTSH
	 l6EHMbF/VxkvlvNdFI+Y+3g1BOQX6XbdG/xEA37OHxK6ZLTeeI66k8gGbRYVbzNPgxU8G
	 /jsoRwyYZx8J7ehxjQ7deXDoazae1XgXJEZI9vgO+S+wEdvomtYNj9iBPVvqX3fcFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF6ulZ7r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481E5606A320;
	Mon, 30 Nov 2026 16:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF6ulZ7r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54DB91F00A2B;
	Mon, 30 Nov 2026 16:30:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796056255;
	bh=6AKHEqfh3ChZT1Lqt/aKPbtghQCP7VKsYjNdPN7EQmw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=JF6ulZ7rN5CUwg/M2MxC8zHplBtFMAxoU+bmZNm532djpL79u1EnJESAYlv2gOwW9
	 uQIudckySXr7or7Igp3+VUplvEbM8R/x+LQIdza08w8+O4QIs/8yqKo8v/b9ZmpXm5
	 icYEmFcw+UQVvrxkrSRcCXtICDKSalNyr0FjMP0dL9HL3VjTeoW7piGnq4OvUQJkxs
	 9wYtQBEh7IiBsaoYJcnir+iCK8waO58e2NVIeGTcijiUiTG6kMSUQz2/ztD5UCHecf
	 BeaiM/DGqsFmG/AvWfkkAHkSjAkbKapr3TethVO+hAMSuruw7OrRUwCgCPNmrZtVbD
	 Km/mPogjucY+w==
Date: Mon, 30 Nov 2026 16:30:46 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>, 
	Andrew Morton <akpm@linux-foundation.org>, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Leon Romanovsky <leon@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Theodore Ts'o <tytso@mit.edu>, Security Officers <security@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw2ii6q7H51U75hU@gremlin>
References: <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <33de19df-1729-4d1c-a6ce-e10e240e0c57@kernel.org>
 <20261127180325.2304501-1-sashal@kernel.org>
 <61b33977-7c05-4d30-9a78-8fc711bd95ef@kernel.org>
 <20261127182602.2521454-1-sashal@kernel.org>
 <iesgqewdy4dou4owj5lhgfq23jcydmvs32qdgil6cklt4br667@bfvlauc3jyen>
 <20261127232600.3012681-1-sashal@kernel.org>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127232600.3012681-1-sashal@kernel.org>

On Fri, Nov 27, 2026 at 06:26:00PM -0500, Sasha Levin wrote:
> On Fri, Nov 27, 2026 at 02:30:23PM -0500, Liam R. Howlett wrote:
> >Are you saying we need to invent a new placement because there was a
> >dmesg wall of text with details buried in there that might have been
> >overlooked?
> >
> >I don't think accepting a wall of text will solve that particular
> >problem, but it is currently why more reviewers are quitting.
>
> On Fri, Nov 27, 2026 at 11:08:51AM -0800, Andrew Morton wrote:
> >I agree with everything Lorenzo has written!
> >
> >I dunno Sasha, everything here seems rather .... wordy.
>
> It might not sound like it, but I agree with Lorenzo too.

Err, no, you absolutely don't based on what you've said :)

>
> 1. What we have right now isn't working. Look at all the complaints about AI
> changelogs, and at Lorenzo having to drop reviewerships over it.

I didn't _have_ to do that, limited resources thing.

And it's not commit messages, it's the _whole damn thing_.

Idiot + LLM = nightmare.

Expert + LLM (usually) much better, as long as no koolaid drunk :)

A prompt change won't fix ANY of that.

So you're conflating 2 things, I think.

Commit messages again I think all we can reasonably achieve is to try to get
them to generate less crap to have to shovel through.

>
> 2. Trying to engineer a prompt that gets this right will be pretty complex.
> There are per-subsystem differences, it's hard to find a good array of cases to
> teach the AI to follow, and different models behave very differently and
> produce different results.

I said it elsewhere, but I think keeping it simple is the only way. But
experimenting with what models ACTUALLY do with prompts is probably useful.

>
> 3. Just prompting it to be more concise/less verbose/etc won't work either,
> it's already way too subjective...

I think this is just your view.

I agree though that IMO it won't get them to generate _good_ commit msgs,
nothing will actually (personal opinion).

But you can get them to generate _less_ crap so _reduce_ my workload.

(I also suspect you can probably _improve_ them with frontier models, they will
still be crap but less crap, but an issue here is people use all sorts of
models).

>
> On top of that, even between subsystems we have different styles of writing
> commit messages. There's no good or bad here, it's very much subjective, and
> the AI acts like a toddler trying to copy everything we throw at it and
> failing. Not only that, humans are not the greatest at writing commit messages
> too, which doesn't help.

I think this i missing the point really. It's a mass thing, all the
per-subsystem stuff and what not is all niceties. We're so far from that.

It's a _mass_ problem. There's far too much mass _to read_. Reduce it please.

>
> I'm very open to suggestions here. There's no specific approach I think will
> work best, but I very much believe that this is a problem we HAVE to solve.

Again I feel you're conflating the general problem (idiots + LLMs) whose only
solution IMO is ignoring, long-term [ with proper provisions for ensuring
talented good faith newcomers can make it ], with the commit msg thing.

Again I think the only reasonable approach is to reduce the volume.

--
Cheers, Lorenzo
