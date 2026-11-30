Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052752;
	b=qdfFAWqJterYZfLtwdzkQSxYCccRZjH+R4lI+/y8MeIpzdjMTLD/bTYQ5T6+mXJ8CkTq
	 J+zw1T0SDQJxHQHYm7x+MBKQEf1ashD9GnTv47pSSStmxv5MaUSKLSA2wZ6IblxYmcS4v
	 jTnCNu6yUWFQ5TyPcEOS+g1PWLA5GD7ksTkdwhrK34YSk1ItrZaW/m+HzgxpokE/QVg08
	 kpDKDQvL1QSR5WBe/8tQretVq55UKVgAtdD85qbx8IVFAEnZDpeGH8aGRzeLIyKivA0Gg
	 3IzukzNm40S349xrb4QgWNbJH3VEB+ctijclqGNTZdH43r5k7r93Oocfx23TILnfcFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052752;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=L2llieYhukYxqdicy+dqijCKnqloisp5NkMw0VyYt08=;
	b=gA3Wkw3TzSK+NWCQAA/fb2HR0p8okhZVnh8zyc2rWG7iYirA5m5G1it6wCBQhHZq8nIR
	 EWcfsQJPUWTrNeCFjekz+ku1cWwPIK5Au56P2WExk8EpxmDQ4vu3SiUwdpv7pj8GZG5PO
	 71nLkDMicQMPsoaSRN9wQTRyF5cg0XmYgbJiJh90STtdU+8OLT4wTkhKlNzTXFzJJEtgv
	 PqeUFflGf5b8NYL1Z6eUVEfSG/JUNzXoRTvS4TVc/J7lV1SPgJRV1yCheV43kOoDyhpPL
	 i8suettc+viN9FwvVmk3xJUldr9qHx1/u8jaXZbDod+tCvIsUzeIaGzZgEeE4booYHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiRGMKsu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68916606A325;
	Mon, 30 Nov 2026 15:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YiRGMKsu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544341F0089F;
	Mon, 30 Nov 2026 15:32:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796052751;
	bh=L2llieYhukYxqdicy+dqijCKnqloisp5NkMw0VyYt08=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YiRGMKsuuCu+96H7Fgq6O/ee1hQmLFSrKWpLBqzQ1vkIg3AvILK/DRaIITjgOlZ3i
	 NYcAlNwmRYL1+0XJCcjh5xVvMOwxilm/mBRa/QCNeJAkde+yLWAexyoqROmLieTaT3
	 yKvpVGlBdXM25uWhd22WAWwQp0InYz9TQXue6D6pSQGyPWJVVr7kpVxcskea9xBBT6
	 a3FiRw2/nFyl13C+GM6LW60CtOdR2YYctJ39H2bwHa1dqcByRNPxzijh1B9PlJelIG
	 eNCMXXF2FTeF6upq9xMEaWVGF35qk6z0XjT7mGr1JJQKoiyuNRetnFPDQvoPFBV5zT
	 AsafYGB9Vyvrw==
Date: Mon, 30 Nov 2026 15:32:22 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Leon Romanovsky <leon@kernel.org>
Cc: Sasha Levin <sashal@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Marc Zyngier <maz@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Theodore Ts'o <tytso@mit.edu>, 
	Security Officers <security@kernel.org>, workflows@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw2WsBotfSWlrkvd@gremlin>
References: <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
 <20261130145245.GC31440@unreal>
 <aw2OIXylx-udNiyl@gremlin>
 <20261130150418.GD31440@unreal>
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
In-Reply-To: <20261130150418.GD31440@unreal>

On Mon, Nov 30, 2026 at 05:04:18PM +0200, Leon Romanovsky wrote:
> On Mon, Nov 30, 2026 at 02:55:31PM +0000, Lorenzo Stoakes (ARM) wrote:
> > On Mon, Nov 30, 2026 at 04:52:45PM +0200, Leon Romanovsky wrote:
> > > On Mon, Nov 30, 2026 at 09:38:39AM -0500, Sasha Levin wrote:
> > > > On Mon, Nov 30, 2026 at 12:40:31PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > > > (Sigh, I guess I got dragged back into this... maybe I'll regret it :)
> > >
> > > <...>
> > >
> > > > > You're adding more work by doing that, also where we want cover letters for >1
> > > > > patch, you're now making the _key_ means of getting a gist of the series
> > > > > actively worse.
> > > > >
> > > > > So again, please, don't do that.
> > > >
> > > > Cool, if there's a strong objection to the cover letter approach, let's figure
> > > > out some other way to make it better.
> > >
> > > Somehow, we survived the pre-AI era without long cover letters for
> > > individual patches or even entire series. I wonder why that should
> > > be different in the AI era.
> > >
> > > I think we can all agree on the following:
> > > 1. Less text is better.
> > > 2. No to AI prose, but yes to a function ladder.
> > > 3. Don't hide basic information.
> > >
> > > Even these three items will significantly improve our lives. We can tailor
> > > additional guidelines later.
> >
> > It's funny that you are the cited counter-example
>
> It is probably my fault, I tried to ride on Sasha's work in this area to
> solve my issues (item 3). He tried to help me.

I completely get that need, and I agree if there's a way we could improve this
I'm all for it.

But I'd prefer this stuff in the commit message, and separate.

This patch is conflating a number of things all at once, and I don't think
succinctness and correctness need to be distinct things.

As you say this has been the requirement for all of the kernel's recent history.

--
Cheers, Lorenzo
