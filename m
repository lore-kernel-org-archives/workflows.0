Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796042442;
	b=XXIgVWKxbHEY7Mk5R+b7p+bIjz5sL4e38VrKoSVYOlTivIJWXPGTsMv6uv+d9P4R3rvK
	 cQ8mrTMzVb43fdKRZF+u8CHMerIjvdxNlpuA7/SnAn53cwIZA3M3+yJhHyLPkhIY/g9BY
	 IeUEvQKhajOOIDt7oSeCTnt2ct265V0pUumZTotAigpSP05magwolquEdV7GnMHskZdoE
	 WAi5npX4KAEDq6l7+E37DH/DjutiJPwFmaEndinabWIb1Ndf+gZeCNRL9+67WVQASvfQc
	 VWduP+NRwNNgakXLfYfEVuMs5BUB5VAZftwDd6huOsf1oYzCFuEmNe1b7YsGfsxeVMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042442;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8nDVi7x27NCpI/hGmSt+fCAyOCsSOssKIWo26z+62X0=;
	b=X6em99YtEZAqiMWa4cJdT/tci7hqqNASaRKkH9pKz8Hwj+8gzsOpdklPNrHNM5NN/yDz
	 4PJlXghJfSO3+n9H0UYsFdOXf7y6cNpXmIp0lC8bGy4Og/lnqaKJfBcK1+FF9T+jBH3cX
	 c7um5o2c8EDtPe/ZoZ4VuDKYBhgM4Zkub0lb+xKaJGaanNkCg30HugAhE5gI4Wob1VJKD
	 3Fzj4upCpL+8PPxiL0NY/RNztNMjQDGXMG9ln5qU4gqBgyU5kQ4tu++6VJBFW3R4FCEND
	 MA85xSAWp4HW9bYDiJvKDMjlhUkUWI7Imlgy1nlGi8Gd+pR4Q6P9FEIuL+U93hPPVhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn681Cq3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC772606A31C;
	Mon, 30 Nov 2026 12:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cn681Cq3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C7DE1F00899;
	Mon, 30 Nov 2026 12:40:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796042442;
	bh=8nDVi7x27NCpI/hGmSt+fCAyOCsSOssKIWo26z+62X0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cn681Cq39oxEPqXWI33oawvjbUvhPkgQ/uC3B9QnY2AoBHAQEGiLevdbp36zO8frE
	 fagZNmOgiFx+JEFsNyjVICk0u0eGgfO2SZfMpffQiDw0vTqylX0Kl6tJ8zEI21Aotw
	 D1n4sAknm7Z+mXJjzPhhyy2++841B61Ck2pbBgS9AYecqDWRD2kCyvNbQiE5O3ZJ7D
	 u29wpMdhF1uCP8SRI1bWNSc2YzoOKIIomKMu8NlSteZluh2ZhCpFnZCWqR54Hd8hIs
	 0l/44U8vZStprvU33oQ5By8otiiPTAfnMkG9dAsEMLjU/6flSv/JbD6lWU46hymghF
	 PCxwv/jXaucQQ==
Date: Mon, 30 Nov 2026 12:40:31 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>, 
	Borislav Petkov <bp@alien8.de>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Jonathan Corbet <corbet@lwn.net>, Linus Torvalds <torvalds@linux-foundation.org>, 
	Leon Romanovsky <leon@kernel.org>, Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Marc Zyngier <maz@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Theodore Ts'o <tytso@mit.edu>, 
	Security Officers <security@kernel.org>, workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw1q05t0GOw_v9kt@gremlin>
References: <awlNYsu1y8EhYgor@1wt.eu>
 <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org>
 <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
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
In-Reply-To: <20261127165951.1741013-1-sashal@kernel.org>

(Sigh, I guess I got dragged back into this... maybe I'll regret it :)

On Fri, Nov 27, 2026 at 11:59:51AM -0500, Sasha Levin wrote:
> On Fri, Nov 27, 2026 at 04:46:58PM +0000, Lorenzo Stoakes (ARM) wrote:
> >I haven't a clue why anybody would say they were too short, I have never seen a
> >slopped patch where that was the case?
> >
> >Why would adding more text address faking? That seems orthogonal really?
>
> Leon gave an example in the thread on the user-visible impact patch [1]. The
> patch came with a trimmed, three line KASAN report, and only the full log
> showed that the crash came from an out-of-tree module written to provoke it.
>
> >Am we in the community permitted to debate the defaults? Or are they already
> >decided upon?
>
> Of course, nothing is decided. I'm sorry if it came across as "shut up", I'm
> honestly not trying to avoid the debate here, I'm just trying to find a middle
> ground.

There's no 'middle ground', the commit message literally cites numerous
maintainers complaining about over-long AI-generated crap, then you defend
_generating more AI crap text_ by, AFAICT, mis-citing Leon as the one
counter-example.

And when I push back on that, you respond with 'subsystems can specify what they
want'. I'm not sure how else to view that?

Re a concrete suggestion, pretty sure I said, but my suggestion is to amend this
series to not tell the AI to generate _more crap_.

It seems aligned with the community's view no?

>
> If we just tell the AI to keep it very short and concise we end up upsetting
> half of the community, and if we ask it to provide more complete explanations
> and logs we upset the other half...
>
> How do we find a happy default here?

As per Leon, your characterisation is not correct:

	On Sun, Nov 29, 2026 at 03:31:34PM +0200, Leon Romanovsky wrote:
	> On Fri, Nov 27, 2026 at 10:39:02AM -0500, Sasha Levin wrote:
	> > On Fri, Nov 27, 2026 at 02:51:35PM +0000, Lorenzo Stoakes (ARM) wrote:
	> > >On Fri, Nov 27, 2026 at 09:31:24AM -0500, Sasha Levin wrote:
	>
	> <...>
	>
	> > >Where was this floated? I didn't hear anything about it? Was it another
	> > >decision made by a cabal behind closed doors? :)
	> >
	> > Hallway track during LPC mostly :) There's no "decision" here. Folks were
	> > raising both concerns: "the changelogs are too long, they suck for humans" and
	> > "the changelogs are too short, we don't get enough information / the AI fakes
	> > stuff".
	>
	> People are not complaining that "the changelogs are too short". They are
	> complaining that AI follows problematic guidelines and hides information to
	> trick maintainers into merging patches.

So 'how can we find a happy default' between [ empty set, those who want shorter
commit messages ] is now an easy question right? :)

Unless you can cite anybody else in the community who wants _more text_ (who
actually does a lot of review of AI slop!)

Wanting it to not make stuff up is a completely separate issue. Very valid, but
I think separate from this.

>
> >So I think I'll disengage from the thread at this point.
>
> The main reason this series came up is to address your concerns, and other
> maintainers', about crappy commit messages. You said at the start that you've

Except when those concerns are raised you dismiss them?...

> had to drop reviewerships and that you're burning out, so clearly something has
> to be done. I'm more than happy to drop this suggestion if you have something
> better to propose. I'm also happy to leave things as-is, but it doesn't sound
> like ANYONE is happy with it.

See above as to suggestion given. Don't tell it to write _more_ bloody text
please even if you're putting it somewhere else :)

Also don't tell it to add a cover letter to single patches, violating the
conventions of probably most of the kernel but certainly mm where out of the
~1000 odd recent single patches sent maybe ~20 had a cover letter, and were
likely corrected on that?

>
> Again, I'm sorry if I made it sound that way, but I'm not trying to shut this
> conversation up. I might have been trying to play the devil's advocate too
> strongly.

That's fine, and arguing about this stuff is fine, but let's avoid suggesting
there is some 'balance' to be maintained between differing points of view when
that seems not to be the case, nor addressing feedback about defaults with 'well
maintainers can just override that'.

I get AI stuff generates emotive responses, but I don't want to feel like I'm
wasting my time here.

I have no issue with being disagreed with, or even being shouted at by Linus for
having a differing view :))) that's par for the course.

So long as we are actually engaging on a level playing field.

>
> I figured that for you it'd be "cheap" to automatically drop the cover letters,
> and you'd get better commit messages.

You're adding more work by doing that, also where we want cover letters for >1
patch, you're now making the _key_ means of getting a gist of the series
actively worse.

So again, please, don't do that.

--
Cheers, Lorenzo
