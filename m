Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960833;
	b=w1mGdbzxkvJ/STOkF5OPlrzH6pQs+SpGJv6EzlhmajbQeUTVLRp/epAdnWaN5Cflgq5M
	 M95DW1VIevWNes2v9QopvLDDP+mlDT3vY8uGvKq9QhhUgLUrBGO1WwdAPi208FD4pQQiF
	 lYZJiD2Dk434emM1B/8UnYLxKIV/4JF1SiJpbEepQyTbnffuc8mxbQjpWC685Pj2Lw/8u
	 150fWhOBCO3ECLL/hLWngf3ejksJ2f4Jjk3UsfmpwAF73hohdOya0aQwYwRNlNpAasYfj
	 8UAB8GPQ2D7JpVdpf+jRlyjob2W3ZEUwgAv2TMHSN8pkofjivajmLZXHtdHOnk3guyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960833;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oyZlv6ry4qrocg7MbbS7M9lC4M5s5yvKXGUjkAOxnkw=;
	b=mRApg5/6e/Hr7Lo085978v5aMMAhic4O5MxMXv8CoCOjBVA9e6RWmgoBWBJ9VxbfrQnU
	 K7TmbMhQz8e2nq6wlklgxLoSZuuT12D5aakMl3wJUrJH/V+B/lR0GwSdi8So790jPGgBz
	 kRvMl9cNxBf4V28dQpiesYhWlv8/gr1WTavqOK1+TPwpGqGmupXErPW2NpGd1wSHVAP7a
	 poxWB5lVPCFzygrhFiR48xwJxewskCHjz7q511e+Y4V2qnuSB4qtSsnLsGk3CHrtoCqSs
	 gj49z1VfrXnmi5U6BYuDK7UAjo1tkzi2KxMwkV1i0cKYzDTLrKtdh4GuDq+NP2IU3AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YD1pKCxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E0D7606A323;
	Sun, 29 Nov 2026 14:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YD1pKCxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADE691F000C1;
	Sun, 29 Nov 2026 14:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795960833;
	bh=oyZlv6ry4qrocg7MbbS7M9lC4M5s5yvKXGUjkAOxnkw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YD1pKCxDKlc2e9Rd0KhCf7cvoN7EWcV8lr1vYriN3tKTMY9hbzDdSt8GzHGVdEcWx
	 HWNOO5OeO3LdPHesl5wdhnA3gwuNSVSm/iM/6X+mMb/Yhe/OTa1weNf1vie7oJIWIu
	 op2R+k0Z0cIHJQggV4kLpNqSiWMbp8Bc+gUMZzm+K9wKRsuxWc/xU+OK6RFxMhHu9M
	 XKc0dAYbJIZSkalsDblr+e+U3dfGQDbv3IuZf3JRqhBx8esrbF3N8fPEuM6+yojdqX
	 i+ORn207szwCloTFRqMAtBd7CA49zOTByE956k1Bx/kXnTm30ThYXylgg2qzJlGPbG
	 +De21xLwGSiEw==
Date: Sun, 29 Nov 2026 16:00:30 +0200
From: Leon Romanovsky <leon@kernel.org>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261129140030.GM774860@unreal>
References: <awlCy3vDs0fKx1ku@gremlin>
 <awlNYsu1y8EhYgor@1wt.eu>
 <33c6cf3a-6b18-4e09-bd5c-68ed2c34de56@kernel.org>
 <awlR9pQUjodcLjZK@gremlin>
 <20261127133756.455469-1-sashal@kernel.org>
 <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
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
In-Reply-To: <awmrvCPm6ZI7Yd7_@gremlin>

On Fri, Nov 27, 2026 at 04:46:58PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Fri, Nov 27, 2026 at 10:39:02AM -0500, Sasha Levin wrote:

<...>

> > >Where was this floated? I didn't hear anything about it? Was it another
> > >decision made by a cabal behind closed doors? :)
> >
> > Hallway track during LPC mostly :) There's no "decision" here. Folks were
> > raising both concerns: "the changelogs are too long, they suck for humans" and
> > "the changelogs are too short, we don't get enough information / the AI fakes
> > stuff".
> >
> 
> I haven't a clue why anybody would say they were too short, I have never seen a
> slopped patch where that was the case?
> 
> Why would adding more text address faking? That seems orthogonal really?

See my answer to Liam https://lore.kernel.org/all/20261129135036.GL774860@unreal

The bottom line is that I started getting flooded with AI-generated reports
backed by entirely fabricated reproducers. I expect the next wave of AI-
generated patches to target driver-internal APIs using completely imaginary
devices.

I'm in a relatively good position here, since none of these reporters has
access to RDMA hardware, but it is overwhelming to review it.

Thanks
