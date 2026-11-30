Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061175;
	b=gXjPj4syqazEPsLCQJDMruCH8rRMuQzsaUsROSew74BEFy9aj+gFZjcCrPZrRBakA2WX
	 LjBABhtVOovpNJRB7PXIjzL8RTTCJ3oU3apFl3vIUmGH7L6Jw3+EovVDzRHFSN61jf1uV
	 D+oR7YdS3lSooPw0PHK39TB8gQDp/1peuVbxgVf3Xw6Zs8S2C7oGvXMuvYaQOI5lawnK9
	 gIMTzEe9lbfNFp6B9wU2vwPQ5OhC0+MCjxcbf/mn3CLfWSB/RymdFtn5wu+fe5i9inkL7
	 HV/37XxFhFXSEDKqXZwr+eyFe3EG9g8w+qXiU4PgbmFRs3sgoVtFbDAKfUqYe/F8mzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061175;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=f2j5Mo/j4E0s+Z3szIMKfwAIMEM+4eRQUB/Xhm3fO8I=;
	b=PB5SpXh++Qio8TJyAcDH/0PngHqcdLij+Qy39grPSu3GjgG8YPnGDS2sH0/6q1FBDGK5
	 NQ7smSXeYC9xJmKSl7uXyrRWJcaOfzFpfTMrBUoR6oV4+jud8hGHBjVWJoa70aHAtCWa0
	 V99+yYmit8Sg2Smr1tNxhyTDXBvMSaROCm+OmP+IvfpUuWHX+r9WwS4l29hrbLxqy2Lln
	 VXebv8357dZTlc86t7ClAM6ziLrasgSWBRMFt8DoKHse9OI34j9cBYNoe1QGouES1OUyk
	 fZS4jY8gV/fL3kFEdqgLypT0VzjBoP5TRtRsJ5ucRY2UkoTfbLNj+XZqFM+pz9DgOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFZ+0Z0v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEA6606A31C;
	Mon, 30 Nov 2026 17:52:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFZ+0Z0v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4FC1F00897;
	Mon, 30 Nov 2026 17:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796061174;
	bh=f2j5Mo/j4E0s+Z3szIMKfwAIMEM+4eRQUB/Xhm3fO8I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PFZ+0Z0vXgPIjFGgg6IJhv2sLXqBOukInJR2clUQ8AGZi+Obav8ZB38hXW/er5ngA
	 JZjZDrHj01wfFoAjzbzE2X39rr2MWhVxlW8Th6lV5b3xVOhLCUgiyM6+UorHOkbbKd
	 8ao+jI8AcSFKaMFcnTn8yBQEpQSovKOpyQPHbJJjLheI496zPwDN/Jzd+wyz4/PrxO
	 czTfZaSlRAWF8TFDad+6loJYG8qTkA2Zbc0thcRDRB3mPNDOnchQrRvB+R8DsKdv5M
	 hU3PLhjP3ahWfTz1podVqnBdMGgNOTORtuaB5o4ilwScmbdjXmbmFpY4WpbhF9MPoR
	 EjnDjk/wi36Lw==
Date: Mon, 30 Nov 2026 17:52:45 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Randy Dunlap <rdunlap@infradead.org>
Cc: Leon Romanovsky <leon@kernel.org>, Sasha Levin <sashal@kernel.org>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Willy Tarreau <w@1wt.eu>, Borislav Petkov <bp@alien8.de>, 
	Krzysztof Kozlowski <krzk@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Linus Torvalds <torvalds@linux-foundation.org>, Mark Brown <broonie@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>, Marc Zyngier <maz@kernel.org>, 
	Eric Dumazet <edumazet@google.com>, Hans de Goede <hansg@kernel.org>, Andrew Lunn <andrew@lunn.ch>, 
	Jonathan Cameron <jic23@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Theodore Ts'o <tytso@mit.edu>, Security Officers <security@kernel.org>, 
	workflows@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Subject: Re: [PATCH 1/2] docs: coding-assistants: ask for short changelogs
 and a cover letter
Message-ID: <aw230NjG6vZ-nVGP@pazuzu>
References: <20261127153902.1320179-1-sashal@kernel.org>
 <awmrvCPm6ZI7Yd7_@gremlin>
 <20261127165951.1741013-1-sashal@kernel.org>
 <aw1q05t0GOw_v9kt@gremlin>
 <aw2Kb9LzRwYzTn4N@laps>
 <20261130145245.GC31440@unreal>
 <aw2OIXylx-udNiyl@gremlin>
 <20261130150418.GD31440@unreal>
 <aw2WsBotfSWlrkvd@gremlin>
 <7511c1e9-a8fe-464a-b041-c98426838d5c@infradead.org>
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
In-Reply-To: <7511c1e9-a8fe-464a-b041-c98426838d5c@infradead.org>

On Mon, Nov 30, 2026 at 09:15:00AM -0800, Randy Dunlap wrote:
> On 11/30/26 7:32 AM, Lorenzo Stoakes (ARM) wrote:
> > This patch is conflating a number of things all at once, and I don't think
> > succinctness and correctness need to be distinct things.
>
> s/don't/do/ ?

Oops, yes :)

>
> since earlier you said:
> I think the correctness bit and the succinctness bit should be separate patches
> also.
>
>

Indeed.

--
Cheers, Lorenzo
