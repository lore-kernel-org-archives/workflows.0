Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051062;
	b=T2+kc6RuAGfN6pJIP+5brDsa74BERy1Sy+cC7TPk6jmRkCYS5OEZfyyAoQeHHzLwmC9H
	 F2fOLKh8dGGFXbn9aoscUSkdr8u03gPzKd9pw6TVkAMQSi0k5TpXmTk9eoUsAfQ+y0KeD
	 0w9/GAn/jwUGM9VYiy8hmVyWFGuWnSgNm4E714A+U0TlS8IOGT3S4jznH3ZxKJ/XCqXYI
	 pV/y/+Auc/YAoe7vu2cx/pM1K98VvuObfV1WaCBoxJ5GRzyvfDAjthd0LHu71opAOJytO
	 ilbvsoCiYbcHoCD6nGRvk91VrVrcTAGzDXi+Gqrcbq2jHjZYgCtkbf/8zTP17mwFALA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051062;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3b3Mp8MrncnZPAWPM9hQD5o0inrnx0gzw6wPQBayVHY=;
	b=A1zj20lGcH9IcEroqymPLsrp7bs2Kds2FCbbQOOlXa7K+Tgsa4FqH64mLdv4modBx50N
	 pVP0kVZYK2SKznwfLeAhNhbfaqjjFPlVZ9c/7XMmKN5H7YGMQbfiy7Eeeylz6Cr0f/EtD
	 dAflN3nSV9YuTgAZ4NHoC3W7KFRGdvAv+hN3p5GXqhp7vIkluOjE9PaSSlAAAKqceJzly
	 DFrRg1QOv9+m3DA+C/jsAgXIzVw8AAlkTbs1ojldQW3rXu+Py7MM7VZ65PZf6egRAV8UM
	 uKOjp00qsPSdU7NTlPHoW/tPHTJQVkrSYcbGG5UQHIyEesA/WstC+WL+Yl00lLhwziA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9WG+Pm1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0746E606A682;
	Mon, 30 Nov 2026 15:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O9WG+Pm1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F931F0089B;
	Mon, 30 Nov 2026 15:04:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796051061;
	bh=3b3Mp8MrncnZPAWPM9hQD5o0inrnx0gzw6wPQBayVHY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=O9WG+Pm1WwFH3n6HA6OILH26IAPsy1ckW7z4L03loURAe0eG3G2yhEbfzDk+qm9pb
	 NEP1splogX+mw7weA7oOLiarK5NeZL0+1310OUIpVa8YyGFp5eGKTWfH1W1fLzHKwt
	 FJWZRR0Ivxq80qGmRmppm9k2EqC+KbvReOn7H4NpQzBew9gPaS+edIiq2RI3kCldpk
	 uXSemOGDI+BLcOzDKKWJ0CvIhW13PskQtAQ7aC9URwBz35MVKoyFpWEbM/QHsdXfaC
	 +w+oQxyz4tTetZ44KRgzRcVjiKyJiON7AYNiAASNUo6yc5qYENSCM6srIOkn5tRY2H
	 fn3x3/M6Qy8gQ==
Date: Mon, 30 Nov 2026 17:04:18 +0200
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
Message-ID: <20261130150418.GD31440@unreal>
References: <awmJ2c87NSDjtSwp@gremlin>
 <20261127143124.1039470-1-sashal@kernel.org>
 <awmU4L01OH9kWEVv@gremlin>
 <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
 <20261130145245.GC31440@unreal>
 <aw2OIXylx-udNiyl@gremlin>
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
In-Reply-To: <aw2OIXylx-udNiyl@gremlin>

On Mon, Nov 30, 2026 at 02:55:31PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Nov 30, 2026 at 04:52:45PM +0200, Leon Romanovsky wrote:
> > On Mon, Nov 30, 2026 at 09:38:39AM -0500, Sasha Levin wrote:
> > > On Mon, Nov 30, 2026 at 12:40:31PM +0000, Lorenzo Stoakes (ARM) wrote:
> > > > (Sigh, I guess I got dragged back into this... maybe I'll regret it :)
> >
> > <...>
> >
> > > > You're adding more work by doing that, also where we want cover letters for >1
> > > > patch, you're now making the _key_ means of getting a gist of the series
> > > > actively worse.
> > > >
> > > > So again, please, don't do that.
> > >
> > > Cool, if there's a strong objection to the cover letter approach, let's figure
> > > out some other way to make it better.
> >
> > Somehow, we survived the pre-AI era without long cover letters for
> > individual patches or even entire series. I wonder why that should
> > be different in the AI era.
> >
> > I think we can all agree on the following:
> > 1. Less text is better.
> > 2. No to AI prose, but yes to a function ladder.
> > 3. Don't hide basic information.
> >
> > Even these three items will significantly improve our lives. We can tailor
> > additional guidelines later.
> 
> It's funny that you are the cited counter-example 

It is probably my fault, I tried to ride on Sasha's work in this area to
solve my issues (item 3). He tried to help me.

Thanks
