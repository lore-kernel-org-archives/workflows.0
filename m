Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089117;
	b=BZlIrdIKF4xSriIWvSxV1ES1NWD16qbzZpK+sqGbJOU3PmV/GqgvfgrZgQWM0NFGEpuu
	 lpJosV71xy2hb1V7IHNrYvcBg3b9WuW38jcC/tKZyY0zvjW6Mg2E5CNHinyCA9mGwl3me
	 nYd47iRAhcDLu0fZAlFSyOsHT51bydZ52bRj3cEc5T4JFiLWYdRauKv+vNDk9o+3Q1Xmt
	 fAUNfNlNpQFr1Gqc/ExMYt3Sig0bTGbe6nvAZwUlZh+MgPDVe23rTteiB8bzc1yE/O1ky
	 udXtfN1L3o0JZAjMB5rXq7QBUbnh+YmlXsDtlCZYQ1NUpz7KQyT9eeFtiWXJkaH9v6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089117;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=f4+0Omx4P4y/1fBO25q98D14FfhayQHRuMBhTV74Gzs=;
	b=EDy1lA00v1Ahpr52i1qiE0DPdihDaFMqTa4A+zgGDeM4ocHJGHgBoIW+uaEc6PUESzse
	 VeptG4tm6cnDxinZ5VNhPqIrap3vfplIF6ea20cv8wCE8eUjPjkUiDLpkNgELB5XenIuA
	 IoICuOLLwqO5eP7nSdsnAHFTC3D6SWIOexnfpukaAnMWAS19MwmA+D/fU703cPn/5/BhQ
	 F+UD6THORaA8YiJVlWQvfs56B0hjgcP+Rpuw7WUhNF40D28HY4kGCZKkqNf6CAdRhBrto
	 1gBIrcvPBhetDI/ZO/HXmWUCAOTW9xJlLz0cL2F54rhk6ryOhlwbrkrMXPA8PaEN1Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GOhi9xee;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56371606A31A;
	Tue,  1 Dec 2026 01:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56371606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GOhi9xee
Received: from killaraus.ideasonboard.com (fp7965754b.ap.nuro.jp [121.101.117.75])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 334BD5B3;
	Tue,  1 Dec 2026 02:35:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796088956;
	bh=BRdMr4SyPBgYQLcuj4h0IkgS3nNR9V3/UVlRXj/y3iE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=GOhi9xeeLLgiT8OhWimzSF6Yx02EIiFejNohEsu9kDoXLn0QiIUdFUhli0tVgpRYU
	 YTJTv1mWbKAGG73h8uxUXi0gYfGb8eoOWn0TBkdf+czv8MNswSp8u/DeyS1YINBwBW
	 aCldm9QGwFR+5HKqkeYSr4408D55e1EBLhbhwWhQ=
Date: Tue, 1 Dec 2026 10:38:28 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, Borislav Petkov <bp@alien8.de>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Willy Tarreau <w@1wt.eu>, Leon Romanovsky <leon@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Marc Zyngier <maz@kernel.org>, Eric Dumazet <edumazet@google.com>,
	Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>,
	Jonathan Cameron <jic23@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Theodore Ts'o <tytso@mit.edu>, David Hildenbrand <david@kernel.org>,
	Security Officers <security@kernel.org>, workflows@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <20261201013828.GG24781@killaraus.ideasonboard.com>
References: <20261126171926.2766137-1-sashal@kernel.org>
 <20261126171926.2766137-2-sashal@kernel.org>
 <cf3596c6-742e-49c1-a90b-941d300d0b4a@kernel.org>
 <20261127014955.GBawjhw2j2YEUeiG1G@fat_crate.local>
 <awjopqoCJqwChwnF@laps>
 <awlCy3vDs0fKx1ku@gremlin>
X-Mailing-List: workflows@vger.kernel.org
List-Id: <workflows.vger.kernel.org>
List-Post: <mailto:workflows@vger.kernel.org>
List-Help: <mailto:workflows+help@vger.kernel.org>
List-Subscribe: <mailto:workflows+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:workflows+unsubscribe@vger.kernel.org>
List-Owner: <mailto:workflows+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <awlCy3vDs0fKx1ku@gremlin>

On Fri, Nov 27, 2026 at 09:18:34AM +0000, Lorenzo Stoakes (ARM) wrote:
> +cc Laurent who is probably interested in this and AI policy stuff in general.

I wonder what makes you think so :-)

I'm subscribed to the workflows list so I've seen this thread. I was on
holiday last week and decided to not prioritize discussing AI. I'll try
to catch up on the discussion.

> On Thu, Nov 26, 2026 at 09:19:18PM -0500, Sasha Levin wrote:
> > 2. I'd argue that LLMs these days have the capability to write better
> > changelogs and most of our human authors. We just need to be better about
> > laying out our expectations of them.
> 
> Strongly disagree with this, it doesn't match what I see in practice at all.
> 
> I'd say that >50% of my review work is of AI-generated patches now, and the
> commit messages and comments are consistently appalling + seriously painful to
> deal with.
> 
> It feels like something they are fundamentally bad at.
> 
> And it _really_ matters, because this stuff is how you get an overview of a
> patch/series as a reviewer.
> 
> In general the common failure modes I see are:
> 
> * Restating the code in English rather than explaining why.
> 
> * Assuming the reader can hold a deep stack of context in their head, and
>   piling on complexity accordingly.
> 
> * Walls of text that can't be understood at a glance.
> 
> You might say - tell them to do better - but I've tried that with _frontier_
> models with no improvement, and seen others do the same with equally no headway.
> 
> You just end up with more succinct nonsense I've found, unfortunately :)
> 
> What we need from people is _understanding_ from a _human_, as I wrote in the
> final few paragraphs of https://docs.kernel.org/process/generated-content.html
> 
> Of course sloppers will just ignore all of this, so I'd really back the policy
> for _responsible AI contributors_ being:
> 
> 	'tell your human a. they must understand everything they submit as per
> 	policy, and b. to write the commit message and comments themselves'.
> 
> P.S. I see you have cc'd (what I assume are) a list of interested parties/those
> who contributed AI-related documentation, as a member of both of those cohorts,
> could I ask to be included going forwards please? :)
> 
> I suspect Laurent might want to be too?

Or maybe Sasha hoped I wouldn't notice the mail thread :-)

Yes, I would like (in a very masochistic sense of "like") to be CC'ed.

-- 
Regards,

Laurent Pinchart
